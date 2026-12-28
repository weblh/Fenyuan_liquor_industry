# -*- coding: utf-8 -*-
import csv, json
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BASE = ROOT / "docs" / "guanjiapo" / "fyl-old-export"
OUT_SQL = ROOT / "backend" / "sql" / "seed_erp_fyl_dict_20261215.sql"
OUT_JSON = ROOT / "docs" / "guanjiapo" / "fyl-dict-catalog.json"
MARK = "[GJP:FYL-OLD]"
ACCT = "广东汾源酒业有限公司"

def find_header(rows, key):
    for i, r in enumerate(rows):
        if any(key in (c or "") for c in r):
            return i
    raise ValueError(key)

def load(glob_name):
    matches = list(BASE.glob(glob_name))
    if not matches:
        raise FileNotFoundError(glob_name)
    with matches[0].open(encoding="utf-8") as f:
        return list(csv.reader(f))

def esc(s):
    if s is None:
        return ""
    return str(s).replace("\\", "\\\\").replace("'", "''").strip()

def num(s):
    s = (s or "").strip().replace(",", "")
    if not s:
        return None
    try:
        return float(s)
    except ValueError:
        return None

def sqlnum(v):
    return "NULL" if v is None else str(v)

def parse_settle():
    rows = load("结算方式*")
    hi = find_header(rows, "结算方式编号")
    out = []
    for r in rows[hi+1:]:
        if len(r) < 4 or not (r[1] or "").strip():
            continue
        out.append({"code": r[1].strip(), "name": r[2].strip(), "mnemonic": (r[3] or "").strip(), "remark": (r[4] or "").strip()})
    return out

def parse_warehouse():
    rows = load("仓库*")
    hi = find_header(rows, "仓库编号")
    out = []
    for r in rows[hi+1:]:
        if len(r) < 3 or not (r[1] or "").strip():
            continue
        out.append({"code": r[1].strip(), "name": r[2].strip(), "mnemonic": (r[3] or "").strip(), "remark": (r[4] or "").strip()})
    return out

def parse_supplier():
    rows = load("供应商*")
    hi = find_header(rows, "供应商编号")
    out = []
    for r in rows[hi+1:]:
        if len(r) < 3 or not (r[2] or "").strip():
            continue
        out.append({
            "code": (r[1] or "").strip(),
            "name": r[2].strip(),
            "addr": (r[3] or "").strip(),
            "phone": (r[4] or "").strip(),
            "contact": (r[12] or "").strip() if len(r) > 12 else "",
            "region": (r[16] or "").strip() if len(r) > 16 else "",
        })
    return out

def parse_customer():
    rows = load("客户*")
    hi = find_header(rows, "客户编号")
    out = []
    for r in rows[hi+1:]:
        if len(r) < 3 or not (r[2] or "").strip():
            continue
        out.append({
            "code": (r[1] or "").strip(),
            "name": r[2].strip(),
            "addr": (r[4] or "").strip() if len(r) > 4 else "",
            "phone": (r[5] or "").strip() if len(r) > 5 else "",
            "contact": (r[11] or "").strip() if len(r) > 11 else "",
            "region": (r[20] or "").strip() if len(r) > 20 else "",
        })
    return out

def parse_product():
    rows = load("存货档案*")
    hi = find_header(rows, "存货编号")
    out = []
    for r in rows[hi+1:]:
        if len(r) < 3 or not (r[1] or "").strip():
            continue
        unit = ((r[7] or "").strip() if len(r) > 7 else "") or "件"
        aux1 = (r[8] or "").strip() if len(r) > 8 else ""
        rate1 = num(r[10] if len(r) > 10 else None)
        # 单位关系1：1辅助单位1 = rate1 × 基本单位；缺省有辅助单位时按 1
        if aux1 and rate1 is None:
            rate1 = 1.0
        out.append({
            "code": r[1].strip(),
            "name": r[2].strip(),
            "spec": (r[4] or "").strip() if len(r) > 4 else "",
            "unit": unit,
            "aux_unit1": aux1,
            "unit_rate1": rate1,
            "brand": (r[15] or "").strip() if len(r) > 15 else "",
        })
    return out

def parse_price():
    rows = load("存货售价*")
    hi = find_header(rows, "存货编号")
    hdr = rows[hi]
    idx = {h.strip(): i for i, h in enumerate(hdr) if h and h.strip()}
    def g(r, k):
        i = idx.get(k)
        return r[i] if i is not None and i < len(r) else ""
    out = []
    for r in rows[hi+1:]:
        code = g(r, "存货编号").strip()
        if not code:
            continue
        out.append({
            "code": code,
            "name": g(r, "存货全名").strip(),
            "unit": g(r, "计量单位").strip(),
            "retail": num(g(r, "参考零售价")),
            "min_sale": num(g(r, "最低售价")),
            "w1": num(g(r, "一级批发价")),
            "w2": num(g(r, "二级批发价")),
            "w3": num(g(r, "三级批发价")),
            "w4": num(g(r, "四级批发价")),
            "w5": num(g(r, "五级批发价")),
            "last_buy": num(g(r, "最近采购价")),
            "last_sale": num(g(r, "最近售价")),
            "ref_cost": num(g(r, "参考成本")),
            "avg_cost": num(g(r, "成本均价")),
        })
    return out

def parse_employee():
    rows = load("职员*")
    hi = find_header(rows, "职员编号")
    out = []
    for r in rows[hi+1:]:
        if len(r) < 3 or not (r[1] or "").strip():
            continue
        phone = str(r[10]).strip() if len(r) > 10 and r[10] else ""
        if phone.endswith(".0"):
            phone = phone[:-2]
        hire = (r[6] or "").strip() or None
        leave_flag = (r[20] or "").strip() if len(r) > 20 else ""
        status = "LEAVE" if leave_flag in ("是", "1", "Y", "y") else "ACTIVE"
        out.append({
            "code": r[1].strip(),
            "name": r[2].strip(),
            "title": (r[7] or "").strip() if len(r) > 7 else "",
            "dept": (r[8] or "").strip() if len(r) > 8 else "",
            "phone": phone,
            "hire": hire,
            "status": status,
            "remark": (r[11] or "").strip() if len(r) > 11 else "",
        })
    return out

def main():
    settle, wh, sup, cus, prod, price, emp = (
        parse_settle(), parse_warehouse(), parse_supplier(), parse_customer(),
        parse_product(), parse_price(), parse_employee(),
    )
    lines = ["-- FYL old dict seed (local only, no write-back)", "-- source_mark = " + MARK, "", "-- settle"]
    for s in settle:
        lines.append(
            "INSERT INTO erp_settle_method (method_code, method_name, mnemonic, source_mark, account_set_name, del_flag, remark)\n"
            "SELECT '%s', '%s', '%s', '%s', '%s', 0, '%s' FROM DUAL\n"
            "WHERE NOT EXISTS (SELECT 1 FROM erp_settle_method WHERE method_code='%s' AND del_flag=0);"
            % (esc(s["code"]), esc(s["name"]), esc(s["mnemonic"]), MARK, ACCT, esc(s["remark"]), esc(s["code"]))
        )
    lines.append("\n-- warehouse")
    for w in wh:
        rem = w["remark"] or (("助记码:" + w["mnemonic"]) if w["mnemonic"] else "")
        lines.append(
            "INSERT INTO erp_warehouse (warehouse_code, warehouse_name, source_mark, account_set_name, del_flag, remark)\n"
            "SELECT '%s', '%s', '%s', '%s', 0, '%s' FROM DUAL\n"
            "WHERE NOT EXISTS (SELECT 1 FROM erp_warehouse WHERE warehouse_code='%s' AND del_flag=0);"
            % (esc(w["code"]), esc(w["name"]), MARK, ACCT, esc(rem), esc(w["code"]))
        )
    lines.append("\n-- warehouse repair: soft-delete garbled names, then overwrite by code")
    lines.append(
        "UPDATE erp_warehouse SET del_flag=1, update_time=CURRENT_TIMESTAMP\n"
        "WHERE del_flag=0 AND warehouse_name LIKE '%%?%%';"
    )
    for w in wh:
        rem = w["remark"] or (("助记码:" + w["mnemonic"]) if w["mnemonic"] else "")
        lines.append(
            "UPDATE erp_warehouse SET warehouse_name='%s', source_mark='%s', account_set_name='%s', remark='%s', update_time=CURRENT_TIMESTAMP\n"
            "WHERE warehouse_code='%s' AND del_flag=0 AND IFNULL(warehouse_name,'') <> '%s';"
            % (esc(w["name"]), MARK, ACCT, esc(rem), esc(w["code"]), esc(w["name"]))
        )
    lines.append("\n-- supplier")
    for p in sup:
        code = p["code"] or ""
        cond = ("partner_code='%s'" % esc(code)) if code else ("partner_name='%s' AND partner_type='SUPPLIER'" % esc(p["name"]))
        lines.append(
            "INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)\n"
            "SELECT '%s', '%s', 'SUPPLIER', '%s', '%s', '%s', '%s', '%s', '%s', 0 FROM DUAL\n"
            "WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE %s AND del_flag=0);"
            % (esc(code), esc(p["name"]), esc(p["contact"]), esc(p["phone"]), esc(p["addr"]), esc(p["region"]), MARK, ACCT, cond)
        )
    lines.append("\n-- customer")
    empty_cus_i = 0
    for p in cus:
        code = p["code"] or ""
        if not code:
            empty_cus_i += 1
            code = "C_NOCODE_%02d" % empty_cus_i
        lines.append(
            "INSERT INTO erp_partner (partner_code, partner_name, partner_type, contact_name, phone, address, province, source_mark, account_set_name, del_flag)\n"
            "SELECT '%s', '%s', 'CUSTOMER', '%s', '%s', '%s', '%s', '%s', '%s', 0 FROM DUAL\n"
            "WHERE NOT EXISTS (SELECT 1 FROM erp_partner WHERE partner_name='%s' AND partner_type='CUSTOMER' AND del_flag=0);"
            % (esc(code), esc(p["name"]), esc(p["contact"]), esc(p["phone"]), esc(p["addr"]), esc(p["region"]), MARK, ACCT, esc(p["name"]))
        )
        if p["code"] != code:
            lines.append(
                "UPDATE erp_partner SET partner_code='%s', update_time=CURRENT_TIMESTAMP\n"
                "WHERE partner_name='%s' AND partner_type='CUSTOMER' AND del_flag=0\n"
                "  AND (partner_code IS NULL OR partner_code='');"
                % (esc(code), esc(p["name"]))
            )
    lines.append("\n-- product (含辅助单位1 / 单位关系1)")
    for p in prod:
        lines.append(
            "INSERT INTO erp_product (product_code, product_name, spec, unit, aux_unit1, unit_rate1, series, source_mark, account_set_name, del_flag, remark)\n"
            "SELECT '%s', '%s', '%s', '%s', %s, %s, '%s', '%s', '%s', 0, '%s' FROM DUAL\n"
            "WHERE NOT EXISTS (SELECT 1 FROM erp_product WHERE product_code='%s' AND del_flag=0);"
            % (
                esc(p["code"]), esc(p["name"]), esc(p["spec"]), esc(p["unit"]),
                ("'%s'" % esc(p["aux_unit1"])) if p.get("aux_unit1") else "NULL",
                sqlnum(p.get("unit_rate1")),
                esc(p["brand"]), MARK, ACCT, esc(p["brand"]), esc(p["code"]),
            )
        )
        if p.get("aux_unit1"):
            lines.append(
                "UPDATE erp_product SET aux_unit1='%s', unit_rate1=%s, update_time=CURRENT_TIMESTAMP\n"
                "WHERE product_code='%s' AND del_flag=0\n"
                "  AND (IFNULL(aux_unit1,'') <> '%s' OR IFNULL(unit_rate1,0) <> %s);"
                % (esc(p["aux_unit1"]), sqlnum(p.get("unit_rate1")), esc(p["code"]),
                   esc(p["aux_unit1"]), sqlnum(p.get("unit_rate1")))
            )
    lines.append("\n-- product price (unique by product_code + unit; 盒/瓶/坛 and 件 are separate rows)")
    for p in price:
        unit = p["unit"] or ""
        unit_cond = ("unit='%s'" % esc(unit)) if unit else "(unit IS NULL OR unit='')"
        lines.append(
            "INSERT INTO erp_product_price (product_code, product_name, unit, retail_price, min_price, wholesale_price1, wholesale_price2, wholesale_price3, wholesale_price4, wholesale_price5, last_purchase_price, last_sale_price, ref_cost, avg_cost, source_mark, account_set_name, del_flag)\n"
            "SELECT '%s', '%s', '%s', %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, '%s', '%s', 0 FROM DUAL\n"
            "WHERE NOT EXISTS (SELECT 1 FROM erp_product_price WHERE product_code='%s' AND %s AND del_flag=0);"
            % (esc(p["code"]), esc(p["name"]), esc(unit), sqlnum(p["retail"]), sqlnum(p["min_sale"]), sqlnum(p["w1"]), sqlnum(p["w2"]), sqlnum(p["w3"]), sqlnum(p["w4"]), sqlnum(p["w5"]), sqlnum(p["last_buy"]), sqlnum(p["last_sale"]), sqlnum(p["ref_cost"]), sqlnum(p["avg_cost"]), MARK, ACCT, esc(p["code"]), unit_cond)
        )
    lines.append("\n-- employee")
    for e in emp:
        hire_sql = ("'%s'" % esc(e["hire"])) if e["hire"] else "NULL"
        lines.append(
            "INSERT INTO erp_employee (emp_code, emp_name, dept_name, title_name, phone, status, hire_date, source_mark, account_set_name, del_flag, remark)\n"
            "SELECT '%s', '%s', '%s', '%s', '%s', '%s', %s, '%s', '%s', 0, '%s' FROM DUAL\n"
            "WHERE NOT EXISTS (SELECT 1 FROM erp_employee WHERE emp_code='%s' AND del_flag=0);"
            % (esc(e["code"]), esc(e["name"]), esc(e["dept"]), esc(e["title"]), esc(e["phone"]), e["status"], hire_sql, MARK, ACCT, esc(e["remark"]), esc(e["code"]))
        )
    OUT_SQL.write_text("\n".join(lines) + "\n", encoding="utf-8")
    catalog = {
        "account_set": ACCT,
        "source_mark": MARK,
        "csv_dir": "docs/guanjiapo/fyl-old-export",
        "seed_sql": "backend/sql/seed_erp_fyl_dict_20261215.sql",
        "ddl_sql": "backend/sql/add_erp_dict_master_20261215.sql",
        "tables": {
            "erp_settle_method": {"zh": "结算方式", "count": len(settle), "sample": settle},
            "erp_warehouse": {"zh": "仓库", "count": len(wh), "codes": [w["code"] for w in wh]},
            "erp_partner_supplier": {"zh": "供应商", "count": len(sup)},
            "erp_partner_customer": {"zh": "客户", "count": len(cus)},
            "erp_product": {
                "zh": "存货档案",
                "count": len(prod),
                "aux_unit_note": "aux_unit1/unit_rate1：1辅助单位=unit_rate1基本单位",
                "with_aux_unit1": sum(1 for p in prod if p.get("aux_unit1")),
            },
            "erp_product_price": {
                "zh": "存货售价",
                "count": len(price),
                "unique_product_codes": len({p["code"] for p in price}),
                "note": "同一存货常有基本单位+件两行，种子按 (product_code, unit) 幂等",
            },
            "erp_employee": {"zh": "职员", "count": len(emp), "sample": emp},
            "erp_unit": {
                "zh": "计量单位",
                "values": sorted({p["unit"] for p in prod if p.get("unit")}),
                "seed_sql": "backend/sql/add_erp_dict_remark_20261205.sql",
                "fix_sql": "backend/sql/fix_erp_fyl_dict_20261228.sql",
            },
        },
        "fix_sql": "backend/sql/fix_erp_fyl_dict_20261228.sql",
        "purchase_bill_required_dicts": [
            "erp_partner(SUPPLIER)", "erp_warehouse", "erp_product", "erp_employee",
            "erp_settle_method", "erp_common_remark", "sys_dict_data(erp_unit)",
        ],
        "crud_apis": {
            "erp_partner": "/api/erp/partners",
            "erp_product": "/api/erp/products",
            "erp_warehouse": "/api/erp/warehouses",
            "erp_employee": "/api/erp/employees",
            "erp_settle_method": "/api/erp/settle-methods",
            "erp_product_price": "/api/erp/product-prices",
        },
        "frontend_pages": {
            "erp_partner": "/base/partner",
            "erp_product": "/base/product",
            "erp_warehouse": "/base/warehouse",
            "erp_employee": "/hr/list",
            "erp_settle_method": "/base/settle-method",
            "erp_product_price": "/base/product-price",
        },
    }
    OUT_JSON.write_text(json.dumps(catalog, ensure_ascii=False, indent=2), encoding="utf-8")
    print("settle", len(settle), "wh", len(wh), "sup", len(sup), "cus", len(cus), "prod", len(prod), "price", len(price), "emp", len(emp))
    print("sql", OUT_SQL.stat().st_size, "json", OUT_JSON.stat().st_size)

if __name__ == "__main__":
    main()
