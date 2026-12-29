local Drama = (function()
local M = {}

function M.theme(accent, size)
 return {
  preset = 'gamesense', accent = accent or {168, 15, 34},
  background = {12, 12, 12}, panel = {17, 17, 17}, element = {28, 28, 28},
  hover = {40, 40, 40}, border = {45, 45, 45},
  text = {205, 205, 205}, subtext = {140, 140, 140},
  rounding = 0, font = 'arial', title_font = 'arial_bold',
  text_size = size or 13, toggle = 'checkbox', tabs = 'side',
 }
end

return M
end)()


local C = {
 dir = 'bw',
 cfg = 'bw/main.json',
 lock = 'bw/_active.lock',
 regions = {},
 grp = {'head', 'chest', 'stomach', 'arm', 'leg', 'neck'},
 rsn = {'spread', 'resolver', 'occlusion', 'death', 'prediction error'},
 jit = {-0.88, 0.42, 0.84, -0.52, 0.28, -0.78, 0.64},
 cd_jit = {-28, 24, -16, 32, -14, 26, -22},
 asym_s = {1, -1, 1, 1, -1},
 asym_a = {58, 56, 42, 58, 48},
 ab_amt = {58, 38, 48},
 ab_yaw = {-13, 17, 9},
 rg_groups = {'', 'auto.', 'scout.', 'awp.', 'revolver.', 'deagle.', 'pistol.'},
 rmult = {1.0, -1.0, 0.5, -0.5, 0.0},
 rpair = {2, 1, 4, 3},
 gl = {'?', '/', '_', '#'},
 hb_all = {true, true, true, true, true, true},
 hb_auto = {true, true, true, false, false, false},
 mp_auto = {true, true, true, false, false, false},
 mp_none = {false, false, false, false, false, false},
 mp_head = {true, false, false, false, false, false},
 mp_chest = {false, true, false, false, false, false},
 mp_pelvis = {false, false, true, false, false, false},
 hb_core = {true, true, true, false, false, false},
 mp_awp = {false, true, true, false, false, false},
 hb_cqc = {true, true, true, true, false, false},
 edges = {1,2, 1,3, 1,5, 2,4, 2,6, 3,4, 3,7, 4,8, 5,6, 5,7, 6,8, 7,8},
 wid_map = {
  [40] = 'scout', [9] = 'awp', [11] = 'auto', [38] = 'auto',
  [1] = 'deagle', [64] = 'r8', [30] = 'tec9', [3] = 'fiveseven',
  [61] = 'usp', [32] = 'usp', [4] = 'glock', [36] = 'pistol', [2] = 'pistol', [63] = 'pistol',
  [7] = 'ak', [16] = 'rifle', [60] = 'rifle', [10] = 'rifle', [13] = 'rifle',
  [8] = 'srifle', [39] = 'srifle',
  [17] = 'smg', [34] = 'smg', [33] = 'smg', [23] = 'smg', [24] = 'smg', [19] = 'smg', [26] = 'smg',
  [35] = 'shotgun', [25] = 'shotgun', [27] = 'shotgun', [29] = 'shotgun',
  [14] = 'lmg', [28] = 'lmg',
 },
 cd_dur = {
  scout = 1.15, awp = 1.35, r8 = 0.52, deagle = 0.48,
  auto = 0.24, shotgun = 0.68, usp = 0.26,
 },
 scoped_wc = {scout = true, awp = true, auto = true, srifle = true},
 scope_dist = {scout = 220, awp = 170, auto = 240, srifle = 450},
 ps_dmg = {scout = 60, awp = 85, deagle = 34, r8 = 45, auto = 26},
 skies = {
  [2] = {bk=6285719338,dn=6285721078,ft=6285722964,lf=6285724682,rt=6285726335,up=6285730635,stars=3500},
  [3] = {bk=155441936,dn=155441802,ft=155441818,lf=155441777,rt=155441874,up=155441905,stars=4000},
  [4] = {bk=99468191699832,dn=121098906941255,ft=106290292308760,lf=102557334804626,rt=97361097874537,up=138727520721658,stars=5000},
  [5] = {bk=169210090,dn=169210108,ft=169210121,lf=169210133,rt=169210143,up=169210149,stars=1200},
 },
 snd_presets = {
  [1] = {hit = '106667529579941', hs = '130751067014774', kill = '79235516485132'},
  [2] = {hit = '130751067014774', hs = '130751067014774', kill = '79235516485132'},
  [3] = {hit = '82633109374433', hs = '79955184656178', kill = '79235516485132'},
 },
 in_jump = (type(buttons) == 'table' and (buttons.jump or buttons.IN_JUMP or buttons.Jump)) or 2,
 in_use = (type(buttons) == 'table' and (buttons.use or buttons.Use or buttons.IN_USE or buttons.interact)) or nil,
 logo_map = {
  '...............',
  '..#............',
  '..#............',
  '..###...#...#..',
  '..#..#..#.#.#..',
  '..#..#..#.#.#..',
  '..###....#.#...',
  '...............',
 },
}
local CFG = {
 rg_en = false, rg_s1t = false, rg_hp = false, rg_wb = false, rg_hs = false, rg_dt = false, rg_thr = false,
 rg_sg = false, rg_vt = false, rg_bp = false, rg_cl = false,
 rg_md = false, rg_mdv = 10, rg_bm = false, rg_sf = false,
 rg_lb = false, rg_os = false,
 js_en = false, js_mode = 2, js_key = false, js_hc = 50,
 res_en = false, res_cv = false,
 aa_en = false, aa_ps = false, aa_fs = false, aa_fs_yaw = false, aa_dg = false, aa_pj = false,
 aa_fl = false, aa_fll = 13, aa_def = false, ab_en = false, aa_bs = false, aa_use = false, aa_inv = false,
 aa_jit_st = 18, aa_jit_duck = 20, aa_jit_mv = 28, aa_jit_air = 40,
 mv_bh = false, mv_as = false, qp_en = false, qp_on = false, mv_ps = false,
 tp_en = false, tp_m3 = false, tp_on = false, tp_dst = 110, tp_col = false, tp_sm = false, tp_native = false, tp_fake = false, fov = 112,
 vm_fov = 98, vm_x = 0, vm_y = 0, vm_z = 0,
 v_night = false, v_ev = -14, v_glow = false, v_sky = 1,
 v_tr = false, v_wf = false, v_hm = false, v_osa = false, v_nade = false, v_dmg = false, v_smk = false, v_bomb = false,
 v_snow = false, v_dim = false,
 v_snd = false, v_vol = 100, snd_hit = '106667529579941', snd_hs = '130751067014774', snd_kill = '79235516485132',
 v_ind = false, v_arr = false, v_log = false,
 wm_en = false, wm_i = {true, false, true, true, false, false},
 kb_en = false,
 t_en = false, t_txt = 'but worked?', t_st = 1,
 ar = 168, ag = 15, ab = 34,
 tr = 238, tg = 238, tb = 242, ta = 215,
}
local ST = {
 id = string.format('%.4f_%d', globals.realtime(), math.random(100000, 999999)),
 standby = false, err = 'ok',
 boot_t0 = globals.realtime(), boot_dur = 0, boot_done = false, want_open = false,
 logo = nil, sc = 1.0, sw = 1920, sh = 1080,
 is_dec = nil, flakes = {}, snow_w = 0, snow_h = 0, menu_dim = 0,
 k_tp_b = nil, k_tg_b = nil, k_tg_c = nil, k_tg_t = nil,
 k_bh = nil, k_as = nil, k_ast = nil, k_hm = {}, k_vfov = {}, k_lag = nil,
 k_dtb = {}, k_dtk = {}, k_hsb = {}, k_hsk = {},
 tp_alt_prev = nil, m3_down = false, tp_at = -10, cam_seq = 0, ab_time = {}, tp_cur_d = 110, vm_vec = nil, use_held = false,
 side = 1, fs = 0, fs_at = 0, move_side = 1, last_move_at = -10,
 ab_flip = {}, ab_stage = {}, ab_t = 0, ab_cnt = 0, ps_t = 0, in_cd = false,
 manual = 0, prev_ml = false, prev_mr = false, prev_mb = false,
 clutch = false, wb_mode = false, rg_act = false,
 aa = {d = 0, c = 0, fs = 0, ab = 0, amt = 0},
 hc_b = {}, hstr = {}, logs = {}, thr_k = {}, dmg_fx = {},
 bomb = {planted = false, exp = 0, tot = 40, site = nil, def = false, def_end = 0},
 tag = 'but worked?', wm = 'Drama | 0 fps | 0 ms', wm_tw = 160, wm_cw = 160,
 wm_nx = 0.99, wm_ny = 0.015, kb_nx = 0.01, kb_ny = 0.34,
 th_w = 204, th_h = 76,
 drag = nil, drag_ox = 0, drag_oy = 0, lmb_prev = false,
 ltag = '', tticks = 0, copen = false, smk = nil,
 lexp = '',
 vis_dirty = false, vis_at = 0,
 scope = false, scope_ev = false, scope_off = 0, aa_bar = 0,
 hm_t = -10, hm_hs = false, hm_k = false,
 wf = {}, kb_list = {}, kb_w = 136, kb_ch = 20, kb_anim = {},
 osa_list = {}, osa_at = 0, cb_mode = nil, cb_rdeg = -90, cb_at = 0,
 rf = 0, pose_f = -1, pose_u = 0, lines = 0, slow = false, draw_fresh = false, draw_n = 0,
 view_at = -10, cmd_at = -10, zoom_until = -10, scope_until = -10, pen_until = -10, push_until = -10,
 aim_fov = 181, aim_at = -10, close_until = -10, camera_short = false,
 threat_at = -10, focus_at = -10,
 predict_until = -10, recover_until = -10, ready_until = -10, fire_times = {}, cover_at = -10, scan_peak = 0,
 qp_org = nil, qp_ret = false, qp_t = 0, mv_mode = 1, mv_bad = 0, mv_prev = 0,
 ps_until = 0, dg_until = 0,
}
local CACHE = {
 en = {}, neye = nil, nslot = nil, ndst = 99999, any_vis = false, any_wb = false, best_wb = 0, hawp = false,
 knife_yaw = nil,
 hp = 100, air = false, duck = false, org = nil,
 px = nil, py = nil, pz = nil, spd = 0, pspd = 0, vy = 0, vt = 0, vx = 0, vz = 0,
 ping = 0, wc = 'other', wname = 'unknown', wid = -1,
 wcid = {}, cursor = 0, sample_at = -1, srv = 0, wc_scan = 'other', focus = 99999,
}
local RES = {players = {}, traits = {}, pending = {}, seen_miss = {}, q = {}}
local TEL = {
 t0 = globals.realtime(), cam_gaps = 0, cam_frames = 0, pose_max = 0, line_max = 0, draw_max = 0,
 deferred = 0, bt_drop = 0, latest = 'idle',
 scans = 0, views = 0, short = 0, limited = 0,
 rnd = 0, k = 0, d = 0, sh = 0, af = 0, h = 0, m = 0, dmg = 0, vt = 0,
 head_aim = 0, aimed = 0,
 repairs = 0,
 probes = 0, positive = 0, edges = 0,
 swaps = 0,
 replies = 0, matched = 0, saved = 0, pruned = 0, early = 0, reply = 0, gaps_menu = 0, ui_lost = 0,
 native_in = 0, native_on = 0,
 pend = {}, mr = {}, hg = {}, wep = {}, racc = {}, rstat = {},
 dlog = {}, slog = {},
 sp_n = 0, sp_s = 0, sp_h = 0, sp_c = 0, sp_d = 0, sp_b = 0,
 ht_n = 0, ht_s = 0, ht_h = 0, ht_c = 0, ht_d = 0,
 fs = 0, fn = 0, fmin = 999, ps = 0, pn = 0, pmax = 0, pst = 0, qpn = 0,
}
local UI, CON, H = {bound = {}}, {visible = {}, text = {}}, {}
ST.scan_end = math.huge
function H.ease_out(t)
 t = utils.clamp(t, 0, 1)
 local u = 1 - t
 return 1 - u * u * u * u
end
function H.safe(tag, fn)
 local ok, err = pcall(fn)
 if not ok then ST.err = tostring(tag) .. ': ' .. tostring(err) end
 return ok
end
function H.lbl(el, s)
 if not el then return end
 s = tostring(s or '')
 if CON.text[el] == s then return end
 if pcall(function() el:set_label(s) end) or pcall(function() el:set(s) end) then CON.text[el] = s end
end
function H.clip(s, n)
 s = tostring(s or '')
 n = n or 235
 if #s <= n then return s end
 while n > 0 and string.byte(s, n + 1) >= 128 and string.byte(s, n + 1) < 192 do n = n - 1 end
 return string.sub(s, 1, n)
end
function H.inc(t, k)
 k = tostring(k or 'nil')
 t[k] = (t[k] or 0) + 1
end
function H.calc_scale(sw, sh)
 ST.resize = true
 ST.sw = sw or 1920
 ST.sh = sh or 1080
 ST.sc = utils.clamp(math.min(ST.sw / 1920, ST.sh / 1080), 0.78, 1.8)
end
function H.fsz(px)
 return math.max(9, math.floor(px * ST.sc + 0.5))
end
function H.upd_vm()
 if CFG.vm_x == 0 and CFG.vm_y == 0 and CFG.vm_z == 0 then
  ST.vm_vec = nil
 else
  ST.vm_vec = vector.new(CFG.vm_x, CFG.vm_y, CFG.vm_z)
 end
end
function H.check_december(toggle)
 local is_d = false
 if os and os.date then
  local ok_l, loc = pcall(function() return os.date('*t') end)
  if ok_l and type(loc) == 'table' and loc.month == 12 then
   is_d = true
  end
  local ts = nil
  if os.time then
   local ok_t, t = pcall(os.time)
   if ok_t and type(t) == 'number' then ts = t end
  end
  if not ts and client and client.unix_time then
   local ok_u, u = pcall(client.unix_time)
   if ok_u and type(u) == 'number' then ts = u end
  end
  if ts then
   local ok_m, msk = pcall(function() return os.date('!*t', ts + 10800) end)
   if ok_m and type(msk) == 'table' and msk.month == 12 then
    is_d = true
   end
  end
 end
 if ST.is_dec == is_d then return end
 ST.is_dec = is_d
 pcall(function() toggle:set_visible(is_d) end)
end
function H.build_logo()
 local buf = {}
 local on_px = string.char(255, 255, 255, 255)
 local off_px = string.char(0, 0, 0, 0)
 local w = #C.logo_map[1]
 for r = 1, #C.logo_map do
  local row = C.logo_map[r]
  for c = 1, w do
   buf[#buf + 1] = (string.sub(row, c, c) == '#') and on_px or off_px
  end
 end
 local ok, tex = pcall(renderer.load_rgba, table.concat(buf), w, #C.logo_map)
 if ok and tex then ST.logo = tex end
end
function H.init_snow(sw, sh)
 if ST.flakes and #ST.flakes > 0 and ST.snow_w > 0 and ST.snow_h > 0 then
  local sx, sy = sw / ST.snow_w, sh / ST.snow_h
  for _, f in ipairs(ST.flakes) do f.x, f.y = f.x * sx, f.y * sy end
  ST.snow_w, ST.snow_h = sw, sh
  return
 end
 ST.snow_w, ST.snow_h = sw, sh
 local fl = {}
 for i = 1, 44 do
  local near = (i > 26)
  fl[i] = {
   x = math.random() * sw,
   y = math.random() * sh,
   sp = near and math.random(40, 62) or math.random(22, 38),
   dr = math.random(7, 18) * ((i % 2 == 0) and 1 or -1),
   sz = near and 2 or 1,
   al = near and math.random(65, 96) or math.random(35, 62),
  }
 end
 ST.flakes = fl
end
-- Проверено: был пустым стабом — client.play_sound не вызывался вообще, поэтому
-- hit/headshot/kill звук молчал всегда, с любыми настройками.
-- Доке: голый числовой id СТРОКОЙ ('123') — ошибка, нужен number или 'rbxassetid://123'.
function H.play_id(raw)
 raw = tostring(raw or '')
 if raw == '' then return end
 local id = tonumber(raw) or raw
 pcall(client.play_sound, id, utils.clamp((CFG.v_vol or 100) / 100, 0, 5))
end
function H.frame_budget()
 if ST.pose_f == ST.rf then return end
 ST.pose_f, ST.pose_u, ST.lines = ST.rf, 0, 0
end
function H.pose_take(cost)
 H.frame_budget()
 if ST.pose_u + cost > (ST.slow and 7 or 10) then return false end
 ST.pose_u = ST.pose_u + cost
 TEL.pose_max = math.max(TEL.pose_max, ST.pose_u)
 return true
end
function H.line(a, b)
 H.frame_budget()
 if ST.lines >= (ST.slow and 16 or 24) or (a - b).Magnitude > 8192 then return nil end
 ST.lines = ST.lines + 1
 TEL.line_max = math.max(TEL.line_max, ST.lines)
 return client.trace_line(a, b)
end
function H.clear_path(a, b)
 local tr = H.line(a, b)
 if not tr then return nil end
 return not tr.hit or (1 - (tr.fraction or 0)) * (b - a).Magnitude <= 1.5
end
function H.pose_refund(n)
 if ST.pose_f == ST.rf then ST.pose_u = math.max(0, ST.pose_u - n) end
end
function H.d_rect(x, y, w, h, r, g, b, a)
 if ST.draw_n >= 364 then return end
 ST.draw_n = ST.draw_n + 1
 if renderer.rounded_rectangle then
  renderer.rounded_rectangle(x, y, w, h, r, g, b, a, 0)
 else
  renderer.rectangle(x, y, w, h, r, g, b, a)
 end
end
function H.d_out(x, y, w, h, r, g, b, a, th)
 if renderer.rounded_outline then
  if ST.draw_n >= 364 then return end
  ST.draw_n = ST.draw_n + 1
  renderer.rounded_outline(x, y, w, h, r, g, b, a, 0, th or 1)
  return
 end
 if ST.draw_n + 4 > 364 then return end
 ST.draw_n = ST.draw_n + 4
 renderer.rectangle_outline(x, y, w, h, r, g, b, a, th or 1)
end
function H.d_txt(x, y, s, opt)
 if ST.draw_n >= 364 then return end
 ST.draw_n = ST.draw_n + 1
 renderer.text_ex(x, y, s, opt)
end
function H.d_line(x1, y1, x2, y2, r, g, b, a, th)
 if ST.draw_n >= 364 then return end
 ST.draw_n = ST.draw_n + 1
 renderer.line(x1, y1, x2, y2, r, g, b, a, th or 1)
end
function H.d_wline(p1, p2, r, g, b, a, th)
 if ST.draw_n >= 364 then return end
 ST.draw_n = ST.draw_n + 1
 renderer.world_line(p1, p2, r, g, b, a, th or 1)
end
function H.d_tri(x1, y1, x2, y2, x3, y3, r, g, b, a)
 if ST.draw_n + 2 > 364 then return end
 ST.draw_n = ST.draw_n + 2
 renderer.triangle(x1, y1, x2, y2, x3, y3, r, g, b, a, true)
end
function H.d_tex(id, x, y, w, h, r, g, b, a)
 if ST.draw_n >= 364 then return end
 ST.draw_n = ST.draw_n + 1
 renderer.texture(id, x, y, w, h, r, g, b, a)
end
function H.box_corners(bx)
 local cf, org, sz = bx.transform, bx.origin, bx.size
 local xa = (cf and cf.RightVector or vector.new(1, 0, 0)) * (sz.X * 0.5)
 local ya = (cf and cf.UpVector or vector.new(0, 1, 0)) * (sz.Y * 0.5)
 local za = (cf and cf.LookVector or vector.new(0, 0, 1)) * (sz.Z * 0.5)
 return {
  org - xa - ya - za, org + xa - ya - za, org - xa + ya - za, org + xa + ya - za,
  org - xa - ya + za, org + xa - ya + za, org - xa + ya + za, org + xa + ya + za,
 }
end
function H.wstat(w)
 w = tostring(w or 'unknown')
 if not TEL.wep[w] then TEL.wep[w] = {sh = 0, h = 0, m = 0, sp = 0, k = 0, d = 0} end
 return TEL.wep[w]
end
function H.rstat(m)
 m = tostring(m or 'auto')
 if not TEL.racc[m] then TEL.racc[m] = {h = 0, m = 0} end
 return TEL.racc[m]
end
function H.ngrp(g)
 if type(g) == 'number' then return C.grp[g] or 'body'
 elseif type(g) == 'string' then
  local l = string.lower(g)
  if #l == 1 then
   local index = tonumber(l)
   if index and C.grp[index] then return C.grp[index] end
  end
  if string.find(l, 'head', 1, true) then return 'head' end
  if string.find(l, 'neck', 1, true) then return 'neck' end
  if string.find(l, 'arm', 1, true) or string.find(l, 'hand', 1, true) then return 'arm' end
  if string.find(l, 'leg', 1, true) or string.find(l, 'foot', 1, true) or string.find(l, 'feet', 1, true) then return 'leg' end
  if string.find(l, 'spine', 1, true) then return 'body' end
  if string.find(l, 'chest', 1, true) or string.find(l, 'thorax', 1, true) or string.find(l, 'upper', 1, true) then return 'chest' end
  if string.find(l, 'stomach', 1, true) or string.find(l, 'pelvis', 1, true) or string.find(l, 'body', 1, true) then return 'stomach' end
  return l
 end
 return 'body'
end
function H.sdist(p, a, b)
 local ab = b - a
 local l2 = ab:Dot(ab)
 if l2 < 0.0001 then return (p - a).Magnitude end
 local t = utils.clamp((p - a):Dot(ab) / l2, 0, 1)
 return (p - (a + ab * t)).Magnitude
end
function H.col(ctrl, a_ovr)
 local v = ctrl and ctrl:get() or nil
 if type(v) == 'table' then
  local c3 = v.Color
  local r = c3 and math.floor(c3.R * 255 + 0.5) or (v[1] or 182)
  local g = c3 and math.floor(c3.G * 255 + 0.5) or (v[2] or 188)
  local b = c3 and math.floor(c3.B * 255 + 0.5) or (v[3] or 198)
  local ra = v.Alpha or v[4] or 255
  local a = a_ovr or ((ra <= 1.0) and math.floor(ra * 255 + 0.5) or math.floor(ra))
  return r, g, b, utils.clamp(a, 0, 255)
 end
 return 182, 188, 198, a_ovr or 255
end
function H.col_tbl(ctrl, a_ovr)
 local r, g, b, a = H.col(ctrl, a_ovr)
 return {r, g, b, a}
end
function H.classify(s, wid)
 if wid and C.wid_map[wid] then return C.wid_map[wid] end
 s = string.lower(tostring(s or ''))
 if string.find(s, 'scar', 1, true) or string.find(s, 'g3sg1', 1, true) or string.find(s, 'auto', 1, true) then return 'auto'
 elseif string.find(s, 'ssg', 1, true) or string.find(s, 'scout', 1, true) then return 'scout'
 elseif string.find(s, 'awp', 1, true) then return 'awp'
 elseif string.find(s, 'revolver', 1, true) or string.find(s, 'r8', 1, true) then return 'r8'
 elseif string.find(s, 'deagle', 1, true) or string.find(s, 'desert', 1, true) then return 'deagle'
 elseif string.find(s, 'tec', 1, true) then return 'tec9'
 elseif string.find(s, 'five', 1, true) then return 'fiveseven'
 elseif string.find(s, 'usp', 1, true) or string.find(s, 'p2000', 1, true) then return 'usp'
 elseif string.find(s, 'glock', 1, true) then return 'glock'
 elseif string.find(s, 'p250', 1, true) or string.find(s, 'dual', 1, true) or string.find(s, 'cz', 1, true) or string.find(s, 'elite', 1, true) or string.find(s, 'pistol', 1, true) then return 'pistol'
 elseif string.find(s, 'ak', 1, true) then return 'ak'
 elseif string.find(s, 'aug', 1, true) or string.find(s, 'sg 55', 1, true) or string.find(s, 'sg55', 1, true) then return 'srifle'
 elseif string.find(s, 'm4a', 1, true) or string.find(s, 'famas', 1, true) or string.find(s, 'galil', 1, true) or string.find(s, 'rifle', 1, true) then return 'rifle'
 elseif string.find(s, 'mac', 1, true) or string.find(s, 'mp9', 1, true) or string.find(s, 'mp7', 1, true) or string.find(s, 'mp5', 1, true) or string.find(s, 'ump', 1, true) or string.find(s, 'p90', 1, true) or string.find(s, 'bizon', 1, true) or string.find(s, 'smg', 1, true) then return 'smg'
 elseif string.find(s, 'nova', 1, true) or string.find(s, 'xm10', 1, true) or string.find(s, 'mag', 1, true) or string.find(s, 'sawed', 1, true) or string.find(s, 'shotgun', 1, true) then return 'shotgun'
 elseif string.find(s, 'm249', 1, true) or string.find(s, 'negev', 1, true) then return 'lmg' end
 return 'other'
end
function H.is_knife_wep(w)
 if type(w) ~= 'table' then return false end
 if w.isMelee == true then return true end
 local s = string.lower(tostring(w.name or w.Name or '') .. ' ' .. tostring(w.model or '') .. ' ' .. tostring(w.type or ''))
 return string.find(s, 'knife', 1, true) ~= nil or string.find(s, 'bayonet', 1, true) ~= nil
  or string.find(s, 'karambit', 1, true) ~= nil or string.find(s, 'butterfly', 1, true) ~= nil
  or string.find(s, 'melee', 1, true) ~= nil or string.find(s, 'talon', 1, true) ~= nil
  or string.find(s, 'skeleton', 1, true) ~= nil or string.find(s, 'daggers', 1, true) ~= nil
end
ST.pending_settings, ST.owned, ST.info = {}, {}, {}
ST.desired, ST.game_known = {}, {}
function H.setting()
 return false
end
function H.release(k)
 if not k then return end
 ST.desired[k] = nil
 ST.pending_settings[k] = nil
 if ST.owned[k] then pcall(ui.reset_setting, k); ST.owned[k] = nil end
end
function H.setting_info(k)
 if ST.info[k] then return true, ST.info[k] end
 local ok, info = pcall(ui.get_setting_info, k)
 if ok and type(info) == 'table' then ST.info[k] = info end
 return ok, info
end
function H.apply_exp(wc)
 ST.lexp = wc
end
function H.refresh_wep()
 local ok, wep = pcall(entity.get_local_weapon)
 if ok and type(wep) == 'table' then
  local wid = tonumber(wep.id or wep.weaponId) or CACHE.wid
  CACHE.wname = tostring(wep.name or wep.Name or wep.model or 'unknown')
  CACHE.wc = H.classify(CACHE.wname .. ' ' .. tostring(wep.model or ''), wid)
  if wid and wid > 0 then
   CACHE.wid = wid
   CACHE.wcid[wid] = CACHE.wc
  end
  H.apply_exp(CACHE.wc)
 end
end
function H.plog(txt, r, g, b)
 table.insert(ST.logs, 1, {t = txt, r = r or 232, g = g or 232, b = b or 236, at = globals.realtime(), y = nil})
 while #ST.logs > 5 do table.remove(ST.logs) end
end
function H.pshot(line)
 table.insert(TEL.slog, line)
 while #TEL.slog > 7 do table.remove(TEL.slog, 1) end
end
function H.combo(key, info, pats)
 if type(info.options) ~= 'table' then return false end
 for _, pat in ipairs(pats) do
  for idx, opt in ipairs(info.options) do
   if string.find(string.lower(tostring(opt)), pat, 1, true) then
    return H.setting(key, idx)
   end
  end
 end
 return false
end
function H.sync_fov_keys()
 for _, it in ipairs(ST.k_vfov) do
  local val = it.vm and CFG.vm_fov or CFG.fov
  H.setting(it.k, utils.clamp(val, it.mn, it.mx))
 end
end
do
 local sw, sh = client.screen_size()
 H.calc_scale(sw, sh)
 H.init_snow(sw, sh)
 local saved_kb = storage.get('bw_kb_pos')
 if type(saved_kb) == 'table' and type(saved_kb[1]) == 'number' and type(saved_kb[2]) == 'number' then
  ST.kb_nx = utils.clamp(saved_kb[1], 0, 1)
  ST.kb_ny = utils.clamp(saved_kb[2], 0, 1)
 end
 local saved_wm = storage.get('bw_wm_pos')
 if type(saved_wm) == 'table' and type(saved_wm[1]) == 'number' and type(saved_wm[2]) == 'number' then
  ST.wm_nx = utils.clamp(saved_wm[1], 0, 1)
  ST.wm_ny = utils.clamp(saved_wm[2], 0, 1)
 end
end
function H.make_theme(ac)
 return {
  preset = 'gamesense',
  accent = ac or {168, 15, 34},
  rounding = 6,
  toggle = 'switch',
  font = 'gotham',
  tabs = 'side',
  text_size = utils.clamp(math.floor((math.max(ST.sw < 850 and 11 or 12, math.min(19, H.fsz(13)))) * (H.menu_scale or 1) + 0.5), 9, 20),
 }
end
do
 local icon_art = {
  ['Favorites'] = '////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8L////C////wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wP////Y////2P///wP///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///1H//////////////1H///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///7///////////////77///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////Lf/////////U////1P////////8t////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////mv////////9m////Z/////////+Z////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8R////9P///+////8L////Cv///+3////2////E////wD///8A////AP///wD///8A////AP///wD///8A////AP///wT///+T////qv///6r///+q////qv///6r////F/////////4v///8A////AP///4v/////////xf///6r///+q////qv///6r///+q////k////wT///8A////AP///xP////2////////////////////////////////////9v///yD///8A////AP///yD////2////////////////////////////////////9v///xP///8A////AP///wD///81////3v/////////p////Tf///yL///8i////E////wD///8A////AP///wD///8T////Iv///yL///9N////6f/////////e////Nf///wD///8A////AP///wD///8A////Dv///6n/////////9////2////8A////AP///wD///8A////AP///wD///8A////AP///17////0/////////7D///8R////AP///wD///8A////AP///wD///8A////AP///wH///9u////+f////////+f////BP///wD///8A////AP///wD///8E////n//////////5////bv///wH///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////NP///+7/////////K////wD///8A////AP///wD///8r/////////+7///80////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////EP////n////m////Av///wD///8A////AP///wD///8C////5v////n///8Q////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////Xv////////+T////AP///w7///+S////kv///w7///8A////k/////////9e////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////s/////////8+////P////9///////////////9////8/////Pv////////+z////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8Q////+f///+3///+N/////f////////+e////nv/////////9////jf///+3////5////EP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///9g////////////////////6v///1D///8A////AP///0n////m////////////////////X////wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///+0//////////////+x////Fv///wD///8A////AP///wD///8W////sf//////////////tP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD////V////8v///2P///8A////AP///wD///8A////AP///wD///8A////AP///2P////y////1f///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8W////Fv///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8W////Fv///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A',
  ['Aimbot'] = '////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///+4////uP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD////r////6////wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD////r////6////wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///yb////w////8P///yb///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///w7///+C////4f/////////////////////////h////gf///w3///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////OP///+b/////////+f///73////3////9////73////5/////////+X///83////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///84////9v////////+X////Ff///wD////r////6////wD///8W////mf/////////2////N////wD///8A////AP///wD///8A////AP///wD///8A////AP///w7////m/////////2f///8A////AP///wD////r////6////wD///8A////AP///2n/////////5f///w3///8A////AP///wD///8A////AP///wD///8A////AP///4L/////////l////wD///8A////AP///wD////X////1////wD///8A////AP///wD///+a/////////4D///8A////AP///wD///8A////AP///wD///8A////Af///+H////5////Ff///wD///8A////AP///wD///8W////Fv///wD///8A////AP///wD///8X////+v///+D///8A////AP///wD///8A////AP///wD///8A////Jv////////+8////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////vv////////8l////AP///wD///8A////uf///+7////u////8v/////////4////7v///+7////T////Fv///wD///8A////AP///wD///8W////2v///+7////u////+P/////////y////7v///+z///+z////uf///+7////u////8v/////////4////7v///+7////T////Fv///wD///8A////AP///wD///8W////2v///+7////u////+P/////////y////7v///+z///+z////AP///wD///8A////Jv////////+8////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////vv////////8k////AP///wD///8A////AP///wD///8A////Af///+H////5////Fv///wD///8A////AP///wD///8W////Fv///wD///8A////AP///wD///8Y////+v///9////8A////AP///wD///8A////AP///wD///8A////AP///4D/////////mf///wD///8A////AP///wD////X////1////wD///8A////AP///wD///+c/////////37///8A////AP///wD///8A////AP///wD///8A////AP///w3////l/////////2n///8A////AP///wD////r////6////wD///8A////AP///2r/////////4////wz///8A////AP///wD///8A////AP///wD///8A////AP///wD///82////9v////////+Z////Fv///wD////r////6////wD///8X////nP/////////2////Nf///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////N////+X/////////+v///77////3////9////7/////6/////////+P///81////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///w3///+A////4P/////////////////////////f////fv///wz///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///yX////w////8P///yX///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD////r////6////wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD////r////6////wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///+4////uP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A',
  ['World'] = '////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8E////BP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD////F////xf///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD////r////6////wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///zr///8J////AP///wD///8A////AP///wD////r////6////wD///8A////AP///wD///8A////Cf///zr///8A////AP///wD///8A////AP///wD///8A////O//////////C////DP///wD///8A////AP///wD////n////5////wD///8A////AP///wD///8M////wv////////87////AP///wD///8A////AP///wD///8A////CP///8H/////////wv///wr///8A////AP///wD///9Q////UP///wD///8A////AP///wr////C/////////8H///8I////AP///wD///8A////AP///wD///8A////AP///wz////C/////////1P///8A////DP///0n///91////df///0j///8L////AP///1P/////////wv///wz///8A////AP///wD///8A////AP///wD///8A////AP///wD///8K////T////wb///9d////7f/////////////////////////s////Wv///wb///9P////Cv///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///1/////+////+f///5z///9k////ZP///53////5/////v///13///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////D////+7////3////PP///wD///8A////AP///wD///89////+P///+3///8O////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////V/////////+W////AP///wD///8A////AP///wD///8A////mP////////9V////AP///wD///8A////AP///wD///8A////A////8f////u////7v///+T///9P////fv////////9a////AP///wD///8A////AP///wD///8A////W/////////99////T////+r////u////7f///8L///8D////A////8f////u////7v///+T///9P////fv////////9a////AP///wD///8A////AP///wD///8A////W/////////99////T////+r////u////7f///8L///8D////AP///wD///8A////AP///wD///8A////Vv////////+X////AP///wD///8A////AP///wD///8A////mf////////9U////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////Dv///+3////4////Pf///wD///8A////AP///wD///9A////+f///+z///8N////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///1z////+////+v///53///9c////Xf///57////6/////v///1r///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8K////Tv///wX///9Z////6//////////////////////////q////WP///wX///9O////Cv///wD///8A////AP///wD///8A////AP///wD///8A////AP///wz////C/////////1L///8A////Cv///1L///9+////fv///1H///8K////AP///1L/////////wv///wz///8A////AP///wD///8A////AP///wD///8A////Cf///8H/////////wv///wr///8A////AP///wD///9Q////UP///wD///8A////AP///wr////C/////////8H///8J////AP///wD///8A////AP///wD///8A////PP/////////C////DP///wD///8A////AP///wD////n////5////wD///8A////AP///wD///8M////wv////////88////AP///wD///8A////AP///wD///8A////AP///zv///8J////AP///wD///8A////AP///wD////r////6////wD///8A////AP///wD///8A////Cf///zv///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD////r////6////wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD////F////xf///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8E////BP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A',
  ['Anti-aim'] = '////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8I////CP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////JP///5P////z////8////5P///8k////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///z7///+v/////f/////////x////8f/////////9////r////z7///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wP///9N////xv//////////////5v///4D///8R////Df///2/////f///////////////O////Xv///wX///8A////AP///wD///8A////AP///wD///8B////c////+P//////////////8f///9V////BP///wD///8A////AP///wD///8E////Vf///8f//////////////+P///9z////Af///wD///8A////AP///wD///80//////////z///+q////Of///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///85////qv////z/////////NP///wD///8A////AP///wD///87/////////53///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///53/////////O////wD///8A////AP///wD///87/////////5z///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///5z/////////O////wD///8A////AP///wD///87/////////5z///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///5z/////////O////wD///8A////AP///wD///87/////////5z///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///5z/////////O////wD///8A////AP///wD///87/////////5z///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///5z/////////O////wD///8A////AP///wD///8u/////////6n///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///6v/////////LP///wD///8A////AP///wD///8U/////////8v///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///83/////////Ev///wD///8A////AP///wD///8A////0/////3///8d////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////Hf////7////S////AP///wD///8A////AP///wD///8A////eP////////+c////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////nv////////93////AP///wD///8A////AP///wD///8A////Cf///+H////+////W////wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///9V/////v///+P///8L////AP///wD///8A////AP///wD///8A////AP///z3////4////+////2f///8A////AP///wD///8A////AP///wD///8A////AP///2D////5////+v///0H///8A////AP///wD///8A////AP///wD///8A////AP///wD///9T////9/////////+f////Ef///wD///8A////AP///wD///8S////oP/////////3////U////wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////Ov///9//////////8f///4T///8U////FP///4X////x/////////9////85////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///w3///+L////9P/////////0////9P/////////0////iv///wz///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////Ff///4X////x////8f///4X///8V////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8I////CP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A',
  ['HUD'] = '////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///82////Vf///1X///9V////Vf///1X///9V////Vf///1X///9V////Vf///1X///9V////Vf///1X///9V////Vf///1X///9V////Nv///wD///8A////AP///xr////9/////////////////////////////////////////////////////////////////////////////////////////////////////f///xr///8A////AP///yf/////////2v///4j///+I////iP///4j///+I////iP///4j///+I////iP///4j///+I////iP///4j///+I////iP///4j////a/////////yf///8A////AP///yf/////////sP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///+w/////////yf///8A////AP///yf/////////sP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///+w/////////yf///8A////AP///yf/////////sP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///+w/////////yf///8A////AP///yf/////////sP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///+w/////////yf///8A////AP///yf/////////sP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///+w/////////yf///8A////AP///yf/////////sP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///+w/////////yf///8A////AP///yf/////////sP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///+w/////////yf///8A////AP///yf/////////sP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///+w/////////yf///8A////AP///yf/////////sP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///+w/////////yf///8A////AP///yf/////////sP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///+w/////////yf///8A////AP///yf/////////0P///2b///9m////Zv///2b///9m////Zv///2b///9m////Zv///2b///9m////Zv///2b///9m////Zv///2b////Q/////////yf///8A////AP///yH//////////////////////////////////////////////////////////////////////////////////////////////////////////////yH///8A////AP///wD///9c////d////3f///93////d////3f///93////d////3f////0////9P///3f///93////d////3f///93////d////3f///93////XP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD////r////6////wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////Mf///6j///+q////qv///6r////4////+P///6r///+q////qv///6j///8w////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////bf////////////////////////////////////////////////////////9s////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///yD///8i////Iv///yL///8i////Iv///yL///8i////Iv///yD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A',
  ['Misc'] = '////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///yj///9C////Ef///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////l///////////////7////0P///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8B////ZP///3f///+Z/////////+z////J/////f///+v///93////d////3f///93////d////3f///93////d////3f///9k////Af///wD///8A////AP///wD///8r////////////////////////////////////////////////////////////////////////////////////////////////////K////wD///8A////AP///wD///8A////UP///2b///+I//////////D////Q/////v///+X///9m////Zv///2b///9m////Zv///2b///9m////Zv///2b///9L////AP///wD///8A////AP///wD///8A////AP///wD///8A////gv////v/////////4////zX///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///xT///8t////Bv///wD///8A////AP///wf///93////t////53///8l////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///5r////////////////////n////E////wD///8A////AP///wD///8A////AP///wD///8W////2v///+7////u////7v///+7////u////7v///+7////u////7v////7////9////8P////j/////////9P///+7////T////Fv///wD///8A////AP///wD///8W////2v///+7////u////7v///+7////u////7v///+7////u////7v////7////9////8f////j/////////9P///+7////T////Fv///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///5j////////////////////m////E////wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////H////yr///8D////AP///wf///91////tv///5r///8j////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wP///+l///////////////V////H////wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////UP///2b///9m////Zv///5//////////6P///9b/////////zf///2b///9m////Zv///2b///9m////Zv///2b///9L////AP///wD///8A////AP///wD///8r////////////////////////////////////////////////////////////////////////////////////////////////////K////wD///8A////AP///wD///8B////ZP///3f///93////d////63/////////5P///9H/////////1v///3f///93////d////3f///93////d////3f///9k////Af///wD///8A////AP///wD///8A////AP///wD///8A////AP///wX///+3///////////////h////J////wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////MP///z3///8J////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A',
  ['Optimization'] = '////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8P////VP///4f///+g////oP///4f///9T////Dv///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////GP///5b////2////////////////////////////////////9f///5X///8X////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///9M////7f/////////t////lv///1b///84////OP///1f///+X////7v/////////s////Sv///wD///8A////AP///wD///8A////AP///wD///8A////AP///1n////8/////P///4j///8M////AP///wD///8A////AP///wD///8A////Df///4r////9////+////1f///8A////AP///wD///8A////AP///wD///8A////NP////n////4////Tf///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///9Q////+f////j///8y////AP///wD///8A////AP///wD///8C////z/////////9i////AP///wD///8A////AP///wD///8A////AP///wD///8A////Gv///6D///80////ZP/////////O////Av///wD///8A////AP///wD///9T/////////7r///8A////AP///wD///8A////AP///wD///8A////AP///wD///8a////2v////////9x////AP///7z/////////T////wD///8A////AP///wD///+x/////////0P///8A////AP///wD///8A////AP///wD///8A////AP///xr////a/////////6P///8D////AP///0b/////////rv///wD///8A////AP///wL////x////7f///wP///8A////AP///wD///8A////AP///wD///8A////Gv///9r/////////o////wP///8A////AP///wP////w////7v///wD///8A////AP///xv/////////wP///wD///8A////AP///wD///8A////AP///wD///8a////2v////////+j////A////wD///8A////AP///wD////F/////////xb///8A////AP///yf/////////sP///wD///8A////AP///wD///8A////AP///wD////L/////////6P///8D////AP///wD///8A////AP///wD///+1/////////yP///8A////AP///xv/////////wP///wD///8A////AP///wD///8A////AP///wD///+G////j////wP///8A////AP///wD///8A////AP///wD////E/////////xf///8A////AP///wL////z////7P///wL///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wP////v////7////wH///8A////AP///wD///+0/////////4D///9m////Zv///2b///9m////Zv///2b///9m////Zv///2b///9m////Zv///2b///9m////Zv///4P/////////sP///wD///8A////AP///wD///9W////////////////////////////////////////////////////////////////////////////////////////////////////U////wD///8A////AP///wD///8C////Zv///3f///93////d////3f///93////d////3f///93////d////3f///93////d////3f///93////d////3f///9m////Av///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A',
  ['Resolver'] = '////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///x3///85////Of///x3///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///xv///+M////4//////////////////////////i////if///xn///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////av////T/////////+f///8P///+g////oP///8P////6//////////P///9n////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///+L//////////b///9+////Ef///wD///8A////AP///wD///8U////gf////f/////////iv///wD///8A////AP///wD///8A////AP///wD///8A////AP///2r/////////5v///y7///8A////Cf///1T///+D////g////1L///8I////AP///zD////n/////////2b///8A////AP///wD///8A////AP///wD///8A////G/////T////2////Lv///wD///9M////5v/////////////////////////m////S////wD///8x////9/////P///8Z////AP///wD///8A////AP///wD///8A////jP////////9+////AP///0z////7/////f///6L///9Z////W////6P////9/////P///0r///8A////gv////////+I////AP///wD///8A////AP///wD///8A////4/////n///8S////Cf///+f////9////UP///wD///8A////AP///wD///9R/////f///+X///8I////FP////r////g////AP///wD///8A////AP///wD///8c/////////8T///8A////VP////////+h////AP///wD///8A////AP///wD///8A////o/////////9S////AP///8f/////////Gf///wD///8A////AP///wD///85/////////6D///8A////g/////////9Z////AP///wD///+r////tv///wz///8A////W/////////+B////AP///6T/////////Nf///wD///8A////AP///wD///84/////////6H///8A////gv////////9a////AP///wD///+2/////////8L///8M////Jf///97///9T////AP///2P////a////Gf///wD///8A////AP///wD///8d/////////8T///8A////U/////////+j////AP///wD///8M////wv/////////C////DP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////4v////r///8T////CP///+b////9////Uf///wD///8A////DP///8L/////////wv///wz///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////if////////+B////AP///0v////8/////f///6T///9c////Jf///wz////C/////////8L///8M////AP///wD///8A////AP///wD///8A////AP///wD///8A////Gf////P////3////MP///wD///9K////5f//////////////3f///wD///8M////wv/////////C////DP///wD///8A////AP///wD///8A////AP///wD///8A////AP///2f/////////5////zH///8A////CP///1L///+B////U////wD///8A////DP///8L/////////wv///wz///8A////AP///wD///8A////AP///wD///8A////AP///wD///+K//////////f///+C////FP///wD///8A////AP///wD///8A////AP///wz////C/////////8L///8M////AP///wD///8A////AP///wD///8A////AP///wD///8A////Zv////L/////////+////8f///+j////Y////wD///8A////AP///wD///8M////wv/////////C////CP///wD///8A////AP///wD///8A////AP///wD///8A////AP///xn///+I////3///////////////2f///wD///8A////AP///wD///8A////DP///8L////+////Kf///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///xn///8z////F////wD///8A////AP///wD///8A////AP///wj///8n////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A',
  ['Builder'] = '////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////BP///yv///8+////DP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///w3///+G////7P//////////////nv///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////HP///9f////////////////////+////UP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8F////zf////////+t////z/////////+R////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///9p/////////7j///+A/////////8r///8G////AP///wD///8A////I////3z///8K////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD////H/////////yz////d/////////3////8A////AP///wD///8l////5P////////9W////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wH////3////5P///wD///88////8/////7///9s////AP///yX////k//////////////9x////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wL////+////1////wD///8A////PP////P////+////hP///+T/////////6/////////9j////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD////n////+P///wz///8A////AP///zz////z//////////////+R////yP////////8u////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///3//////////7P///xD///8A////AP///wD///88////7f///43///9h/////////8r///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////f//////////s////MP///wD///8F////BP///wD///8A////CP///3j////6////+f///zX///8A////AP///wD///8A////AP///wD///8A////AP///wD///9//////////+z///8w////AP///xr////Y////8P///8D////A////8f/////////z////UP///wD///8A////AP///wD///8A////AP///wD///8A////AP///3//////////7P///zD///8A////Gv///9r/////////+f//////////////7////53///8i////AP///wD///8A////AP///wD///8A////AP///wD///8A////f//////////s////MP///wD///8a////2v////////+j////Bf///x3///8c////A////wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///9+/////////+z///8w////AP///xr////a/////////6P///8D////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///xv//////////////1P///8A////Gv///9r/////////o////wP///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///+S/////////+T///8/////2v////////+j////A////wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8B////kv///////////////////6P///8D////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////Af///5L/////////o////wP///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wH///8s////Av///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A////AP///wD///8A',
 }
 local icons = {}
 for name, data in pairs(icon_art) do
  local ok, id = pcall(renderer.load_rgba_base64, data, 24, 24)
  if ok then icons[name] = id end
 end

 local swatches = {{154, 195, 28}, {168, 15, 34}, {55, 177, 218}, {201, 86, 205}, {238, 238, 240}}
 local heights = {toggle = 20, slider = 32, dropdown = 36, multiselect = 36, keybind = 20, color = 20, textbox = 20, label = 16, button = 26}
 local green = {154, 195, 28}

 local function forward(target, handle)
  return setmetatable(handle, {__index = function(_, name)
   return function(_, ...) return target[name](target, ...) end
  end})
 end

 local function wrap_group(real, record)
  local group = {}
  for kind in pairs(heights) do
   group[kind] = function(_, label, ...)
    local arguments = {...}
    local element = real[kind](real, label, ...)
    local item = {kind = kind, label = label, element = element, visible = true, callbacks = {}}
    if kind == 'dropdown' or kind == 'multiselect' then item.options = arguments[1] end
    if kind == 'slider' then
     item.minimum, item.maximum = arguments[1], arguments[2]
     item.step = arguments[4] and arguments[4].step or 1
    end
    if kind == 'button' then item.press = arguments[1] end
    table.insert(record.items, item)
    local handle = {}
    function handle:set_visible(value)
     item.visible = value
     if element then element:set_visible(value) end
    end
    function handle:set_label(value)
     item.label = value
     if element then element:set_label(value) end
    end
    function handle:set_options(list)
     item.options = list
     element:set_options(list)
    end
    function handle:on_user(callback) item.user = callback end
    function handle:on_change(callback)
     table.insert(item.callbacks, callback)
     element:on_change(callback)
    end
    return forward(element, handle)
   end
  end
  return forward(real, group)
 end

 H.help = {
 ['Freestanding'] = 'Прячет голову: поворачивает вас к ближней стене.',
 ['Spread guard'] = 'Не даёт стрелять при большом разбросе.',
 ['Learn from shots'] = 'Резольвер запоминает угол, который дал попадание.',
 ['Enemy side'] = 'Auto решает сам, Force ставит одну сторону всем врагам.',
 ['Guess before first miss'] = 'Угадывает сторону по стенам ещё до первого выстрела.',
 ['Remember hit angle (s)'] = 'Сколько секунд помнить удачный угол.',
 ['Body aim after misses (0 off)'] = 'После стольких промахов целится в тело.',
 ['Safe point after misses (0 off)'] = 'После стольких промахов берёт безопасные точки.',
 ['Lua fake lag'] = 'Задерживает пакеты, чтобы вас было сложнее попасть.',
 ['Flick'] = 'Иногда резко дёргает тело в сторону и обратно.',
 ['Delta guard'] = 'Подправляет угол, если разница тела и головы стала маленькой.',
 ['Prime jitter'] = 'Неровный рисунок джиттера вместо простого влево-вправо.',
 ['Defensive pitch'] = 'Защитный наклон головы: резко меняет pitch в отдельные моменты.',
 ['Anti-bruteforce'] = 'Меняет сторону после выстрела врага по вам.',
 ['Defensive'] = 'Когда включать резкие защитные углы.',
 ['Defensive yaw'] = 'Поворот в защитный момент.',
 ['Defensive every N packets'] = 'Как часто срабатывает защита.',
 ['Defensive length (packets)'] = 'Сколько пакетов длится защита.',
 ['Defensive only with double tap'] = 'Защита только при активном DT.',
 }

 local function wrap_text(text, limit)
  local lines, line = {}, ''
  for word in string.gmatch(text, '%S+') do
   local try = line == '' and word or (line .. ' ' .. word)
   if line ~= '' and renderer.measure_text(try, 12, 'ui') > limit then
    table.insert(lines, line)
    line = word
   else line = try end
  end
  if line ~= '' then table.insert(lines, line) end
  return lines
 end

 local function help_button(x, y, active)
  local c = active and green or {150, 150, 150}
  renderer.circle_outline(x, y, c[1], c[2], c[3], 255, 9, 0, 1, 1)
  renderer.text_ex(x, y - 6, '?', {font = 'ui', size = 11, align = 'center', color = {c[1], c[2], c[3], 255}})
 end

 local function help_popup(item, x, y)
  local lines = wrap_text(H.help[item.label], 220)
  local width = 0
  for _, line in ipairs(lines) do width = math.max(width, (renderer.measure_text(line, 12, 'ui'))) end
  width += 14
  local height = #lines * 15 + 10
  local screen_w = client.screen_size()
  local left = utils.clamp(x - width / 2, 4, math.max(4, screen_w - width - 4))
  local top = y - 10 - height
  if top < 4 then top = y + 10 end
  renderer.rectangle(left, top, width, height, 8, 8, 8, 250)
  renderer.rectangle_outline(left, top, width, height, green[1], green[2], green[3], 255, 1)
  for index, line in ipairs(lines) do
   renderer.text_ex(left + 7, top + 5 + (index - 1) * 15, line, {font = 'ui', size = 12, color = {225, 225, 225, 255}})
  end
 end

 function H.skin(real)
  pcall(function() real:set_open(false) end)
  local pages = {}
  local state = {open = false, page = 1, x = 40, y = 40, width = 620, height = 420, scroll = {}}
  local press, expanded, listening
  local window = {}
  local draw, zoom = renderer, 1
  local favorites = type(storage.get('drama_fav')) == 'table' and storage.get('drama_fav') or {}
  local favorite_page

  local function sx(value) return state.x + (value - state.x) * zoom end
  local function sy(value) return state.y + (value - state.y) * zoom end

  local renderer = setmetatable({
   rectangle = function(x, y, w, h, ...) draw.rectangle(sx(x), sy(y), w * zoom, h * zoom, ...) end,
   rectangle_outline = function(x, y, w, h, ...) draw.rectangle_outline(sx(x), sy(y), w * zoom, h * zoom, ...) end,
   gradient = function(x, y, w, h, ...) draw.gradient(sx(x), sy(y), w * zoom, h * zoom, ...) end,
   texture = function(id, x, y, w, h, ...) draw.texture(id, sx(x), sy(y), w * zoom, h * zoom, ...) end,
   push_clip = function(x, y, w, h) draw.push_clip(sx(x), sy(y), w * zoom, h * zoom) end,
   circle_outline = function(x, y, r, g, b, a, radius, ...) draw.circle_outline(sx(x), sy(y), r, g, b, a, radius * zoom, ...) end,
   text_ex = function(x, y, value, options)
    local scaled = table.clone(options)
    scaled.size = math.floor((options.size or 12) * zoom + 0.5)
    draw.text_ex(sx(x), sy(y), value, scaled)
   end,
  }, {__index = draw})

  local function favorite_groups()
   local columns = {{label = 'Favorites', side = 'left', items = {}}, {label = 'More', side = 'right', items = {}}}
   local count = 0
   for _, page in ipairs(pages) do
    if page ~= favorite_page then
     for _, record in ipairs(page.groups) do
      for _, item in ipairs(record.items) do
       if item.id and favorites[item.id] then
        count += 1
        table.insert(columns[count % 2 == 1 and 1 or 2].items, item)
       end
      end
     end
    end
   end
   if count == 0 then
    table.insert(columns[1].items, {kind = 'label', label = 'Hold a setting to add it', visible = true})
   end
   return columns
  end

  function window:tab(title)
   local name = title:match('%a.*') or title
   local real_tab = real:tab(name)
   local page = {name = name, groups = {}}
   table.insert(pages, page)
   return forward(real_tab, {group = function(_, label, side)
    local record = {label = label, side = side or (#page.groups % 2 == 0 and 'left' or 'right'), items = {}}
    table.insert(page.groups, record)
    return wrap_group(real_tab:group(label, side), record)
   end})
  end
  function window:is_open() return state.open end
  function window:set_open(value)
   state.open = value
   expanded, listening, press, state.help = nil, nil, nil, nil
   client.capture_input(value)
  end
  function window:get_position() return state.x, state.y end
  function window:set_position(x, y) state.x, state.y = x, y end
  function window:set_size(width, height) state.width, state.height = width, height end

  local function commit(item, ...)
   item.element:set(...)
   for _, callback in ipairs(item.callbacks) do pcall(callback, item.element:get()) end
   if item.user then pcall(item.user, item.element:get()) end
  end

  local function write(x, y, value, shade, align)
   renderer.text_ex(x, y, tostring(value), {font = 'ui', size = 12, align = align or 'left', color = {shade, shade, shade, 255}})
  end

  local function frame(x, y, width, height, shade)
   renderer.rectangle(x, y, width, height, shade, shade, shade, 255)
  end

  local function draw_item(item, x, y, width)
   if item.kind == 'toggle' then
     local goal = item.element:get() and 1 or 0
     item.blend = (item.blend or goal) + (goal - (item.blend or goal)) * math.min(1, globals.frametime() * 14)
     frame(x, y + 5, 10, 10, 0)
     renderer.rectangle(x + 1, y + 6, 8, 8, math.floor(70 + (green[1] - 70) * item.blend), math.floor(70 + (green[2] - 70) * item.blend), math.floor(70 + (green[3] - 70) * item.blend), 255)
    write(x + 18, y + 3, item.label, 205)
   elseif item.kind == 'slider' then
    local value = item.element:get()
    local share = utils.clamp((value - item.minimum) / math.max(1e-6, item.maximum - item.minimum), 0, 1)
    write(x + 18, y + 2, item.label, 205)
    write(x + width, y + 2, value, 205, 'right')
    frame(x + 18, y + 19, width - 18, 8, 45)
    renderer.rectangle(x + 18, y + 19, (width - 18) * share, 8, green[1], green[2], green[3], 255)
   elseif item.kind == 'dropdown' or item.kind == 'multiselect' then
    local value = item.element:get()
    local shown = item.kind == 'dropdown' and item.options[value] or nil
    if not shown then
     local chosen = {}
     for index, option in ipairs(item.options) do
      if type(value) == 'table' and value[index] then table.insert(chosen, option) end
     end
     shown = #chosen > 0 and table.concat(chosen, ', ') or '-'
    end
    write(x + 18, y + 2, item.label, 205)
    frame(x + 18, y + 17, width - 18, 17, 36)
    write(x + 24, y + 19, shown, 170)
    write(x + width - 6, y + 19, 'v', 140, 'right')
     if expanded ~= item then item.reveal = 0 return end
     item.reveal = math.min(1, (item.reveal or 0) + globals.frametime() * 7)
     for index, option in ipairs(item.options) do
      if index > math.ceil(#item.options * item.reveal) then break end
      local active = item.kind == 'dropdown' and value == index or type(value) == 'table' and value[index]
     local row = y + 36 + (index - 1) * 17
     frame(x + 18, row, width - 18, 17, 30)
     renderer.text_ex(x + 24, row + 2, option, {font = 'ui', size = 12, color = active and {green[1], green[2], green[3], 255} or {190, 190, 190, 255}})
    end
   elseif item.kind == 'keybind' then
    local key = item.element:get_key()
    write(x + 18, y + 3, item.label, 205)
    write(x + width, y + 3, listening == item and '[...]' or '[' .. tostring(key) .. ']', 130, 'right')
   elseif item.kind == 'color' then
    local value = item.element:get()
    write(x + 18, y + 3, item.label, 205)
    local color = value.Color
    renderer.rectangle(x + width - 24, y + 5, 24, 10, color and color.R * 255 or value[1], color and color.G * 255 or value[2], color and color.B * 255 or value[3], 255)
   elseif item.kind == 'button' then
    frame(x + 18, y + 3, width - 18, 20, 36)
    write(x + 18 + (width - 18) / 2, y + 6, item.label, 210, 'center')
   else
    write(x + 18, y + 2, item.kind == 'textbox' and item.label .. ': ' .. tostring(item.element:get()) or item.label, 160)
   end
  end

  local function item_height(item)
   local extra = expanded == item and #item.options * 17 or 0
   return heights[item.kind] + extra
  end

  local function tap(item, x, y, left, top, width)
   if item.kind == 'toggle' then commit(item, not item.element:get())
   elseif item.kind == 'button' then
    if item.press then pcall(item.press) end
   elseif item.kind == 'keybind' then listening = item
   elseif item.kind == 'color' then
    state.swatch = (state.swatch or 0) % #swatches + 1
    local color = swatches[state.swatch]
    commit(item, {color[1], color[2], color[3], 255})
   elseif item.kind == 'dropdown' or item.kind == 'multiselect' then
    local index = math.floor((y - top - 36) / 17) + 1
    if expanded ~= item then expanded = item
    elseif index < 1 or index > #item.options then expanded = nil
    elseif item.kind == 'dropdown' then
     commit(item, index)
     expanded = nil
    else
     local value = table.clone(item.element:get())
     value[index] = not value[index]
     commit(item, value)
    end
   end
  end

  local function slide(item, mouse_x, left, width)
   local share = utils.clamp((mouse_x - left - 18) / math.max(1, width - 18), 0, 1)
   local raw = item.minimum + share * (item.maximum - item.minimum)
   local value = utils.clamp(math.floor(raw / item.step + 0.5) * item.step, item.minimum, item.maximum)
   if value ~= item.element:get() then commit(item, value) end
  end

  client.set_event_callback('input', function(event)
   if not listening or event.kind ~= 'key' or not event.down then return end
   local _, mode = listening.element:get_key()
   commit(listening, event.key, mode)
   listening = nil
  end)

  client.set_event_callback('paint_ui', function()
   if not state.open or ST.standby then return end
   zoom = H.menu_scale or 1
   local real_x, real_y = client.mouse_position()
   local mouse_x, mouse_y = state.x + (real_x - state.x) / zoom, state.y + (real_y - state.y) / zoom
   if not favorite_page then
    favorite_page = {name = 'Favorites', groups = {}}
    table.insert(pages, favorite_page)
    for _, page in ipairs(pages) do
     for _, record in ipairs(page.groups) do
      for _, item in ipairs(record.items) do item.id = page.name .. '/' .. record.label .. '/' .. item.label end
     end
    end
   end
   local down = client.key_state('Mouse1')
   local began = down and not state.down
   local ended = not down and state.down
   state.down = down
   local x, y, width, height = state.x, state.y, state.width, state.height
   local inside = mouse_x >= x and mouse_x <= x + width and mouse_y >= y and mouse_y <= y + height
   if began and inside and not H.on_panel(real_x, real_y) then press = {x = mouse_x, y = mouse_y, last = mouse_y, rx = real_x, ry = real_y, at = globals.realtime()} end
   local help_x, help_y, help_hit

   frame(x, y, width, height, 0)
   frame(x + 1, y + 1, width - 2, height - 2, 60)
   frame(x + 2, y + 2, width - 4, height - 4, 40)
   frame(x + 5, y + 5, width - 10, height - 10, 60)
   frame(x + 6, y + 6, width - 12, height - 12, 17)
   local half = (width - 12) / 2
   renderer.gradient(x + 6, y + 6, half, 2, 55, 177, 218, 255, 201, 86, 205, 255, true)
   renderer.gradient(x + 6 + half, y + 6, half, 2, 201, 86, 205, 255, 204, 194, 39, 255, true)
   frame(x + 6, y + 8, 64, height - 14, 12)
   write(x + width - 20, y + 12, 'x', 150, 'center')

   local tab_height = math.floor((height - 40) / math.max(1, #pages))
   for index, page in ipairs(pages) do
    local top = y + 16 + (index - 1) * tab_height
    local active = state.page == index
    if active then frame(x + 6, top, 64, tab_height, 26) end
    local shade = active and 255 or 100
    if icons[page.name] then
     renderer.texture(icons[page.name], x + 26, top + (tab_height - 34) / 2, 24, 24, shade, shade, shade, 255)
    end
    write(x + 38, top + (tab_height - 34) / 2 + 24, page.name == 'Optimization' and 'FPS' or page.name, shade, 'center')
    if ended and press and not press.moved and press.x >= x + 6 and press.x < x + 70 and press.y >= top and press.y < top + tab_height then
      state.page, expanded, state.help, state.slide = index, nil, nil, 1
    end
   end

   local page = pages[state.page]
   if not page then return end
   if page == favorite_page then page.groups = favorite_groups() end
   state.slide = math.max(0, (state.slide or 0) - globals.frametime() * 6)
   local column_width = math.floor((width - 70 - 36) / 2)
   local view_top, view_height = y + 26, height - 36
   for column, side in ipairs({'left', 'right'}) do
    local left = x + 82 + (column - 1) * (column_width + 12)
    local key = state.page .. side
    local offset = state.scroll[key] or 0
    -- Проверено: раньше offset переклэмпивался только во время активного драга (строка ниже).
    -- В AA (и не только) часть строк показывается/прячется условно (Defensive pitch/yaw и т.д.),
    -- высота списка "на лету" меняется. Если проскроллить вниз, а потом строки схлопнутся —
    -- старый offset оставался больше новой высоты контента, cursor улетал в минус и список
    -- визуально "ломался" (пустое место / непонятная прокрутка), почему это и ощущалось
    -- именно как "листаю вниз — и всё, капец". Переклэмп на каждый кадр, а не только на драге.
    local probe = 16
    for _, record in ipairs(page.groups) do
     if record.side == side then
      local rtotal = 16
      for _, item in ipairs(record.items) do
       if item.visible then rtotal += item_height(item) end
      end
      probe += rtotal + 16
     end
    end
    local max_scroll = math.max(0, probe - view_height)
    if offset > max_scroll then offset = max_scroll; state.scroll[key] = offset end
    local cursor = view_top + 8 - offset + math.floor(state.slide * state.slide * 24)
    local in_column = press and press.x >= left and press.x < left + column_width and press.y >= view_top and press.y < view_top + view_height
    renderer.push_clip(left - 1, view_top - 8, column_width + 2, view_height + 8)
    for _, record in ipairs(page.groups) do
     if record.side ~= side then continue end
     local total = 16
     for _, item in ipairs(record.items) do
      if item.visible then total += item_height(item) end
     end
     renderer.rectangle_outline(left, cursor, column_width, total, 45, 45, 45, 255, 1)
     frame(left + 10, cursor - 6, #record.label * 7 + 8, 12, 17)
     write(left + 14, cursor - 7, record.label, 225)
     local row = cursor + 10
     for _, item in ipairs(record.items) do
      if not item.visible then continue end
      local size = item_height(item)
      local tip = H.help[item.label]
      local inner = column_width - 24 - (tip and 18 or 0)
      local hx, hy = left + column_width - 14, row + (item.kind == 'button' and 13 or 10)
      local shown_row = row + size > view_top - 20 and row < view_top + view_height
      if shown_row then
       draw_item(item, left + 12, row, inner)
       if item.id and favorites[item.id] then renderer.rectangle(left + 4, row + 8, 4, 4, green[1], green[2], green[3], 255) end
       if tip then
        help_button(hx, hy, state.help == item)
        if state.help == item and hy > view_top and hy < view_top + view_height then help_x, help_y = hx, hy end
       end
      end
      local on_help = tip and press and math.abs(press.x - hx) <= 18 and math.abs(press.y - hy) <= 18
      if on_help and press.y >= view_top and press.y < view_top + view_height then
       if ended and not press.moved then
        help_hit = true
        state.help = state.help ~= item and item or nil
       end
      elseif in_column and press.y >= row and press.y < row + size then
       if item.kind == 'slider' and down and not press.moved and press.y >= row + 14 then press.slider = item end
       if press.slider == item then slide(item, mouse_x, left + 12, inner)
       elseif down and not press.moved and not press.held and item.id and globals.realtime() - press.at > 0.55 then
        press.held = true
        favorites[item.id] = not favorites[item.id] or nil
        storage.set('drama_fav', favorites)
       elseif ended and not press.moved and not press.held and (item.element or item.press) then
        tap(item, mouse_x, mouse_y, left + 12, row, inner)
        -- Проверено: tap() у dropdown меняет `expanded` (открыть/выбрать/закрыть), от чего
        -- тут же меняется item_height(item). Старый `size` (посчитан до тапа) использовался
        -- для продвижения row — из-за этого ровно 1 кадр все строки ниже съезжали/накладывались
        -- друг на друга (раскрытый список внезапно схлопнулся, а раскладка ещё нет). Пересчитываем
        -- сразу, без задержки на кадр.
        size = item_height(item)
       end
      end
      row += size
     end
     cursor += total + 16
    end
    renderer.pop_clip()
    if in_column and down and not press.slider then
     if math.abs(mouse_y - press.y) > 10 then press.moved = true end
     if press.moved then
      local content = cursor + offset - view_top
      state.scroll[key] = utils.clamp(offset + press.last - mouse_y, 0, math.max(0, content - view_height))
     end
    end
   end

   if state.help and help_x then help_popup(state.help, help_x, help_y) end
   if ended and press and not press.moved and not help_hit then state.help = nil end

   if press and down then
    if press.y < y + 26 and press.x > x + 70 then
     state.x, state.y = x + real_x - press.rx, y + real_y - press.ry
     press.moved = press.moved or math.abs(real_x - press.rx) + math.abs(real_y - press.ry) > 6
     press.rx, press.ry = real_x, real_y
    else
     press.last = mouse_y
    end
   end
   if ended then
    if press and not press.moved and press.x > x + width - 34 and press.y < y + 26 then window:set_open(false) end
    press = nil
   end
  end)

  return forward(real, window)
 end
end
local win = gui.window({
 title = 'Drama',
 subtitle = '',
 width = math.floor(utils.clamp(ST.sw * 0.44, 385, 630)),
 height = math.floor(utils.clamp(ST.sh * 0.68, 295, 476)),
 theme = H.make_theme(),
 key = false,
 follow_menu = false,
})
pcall(function() win:set_open(false) end)
local con_win = gui.window({
 title = 'Drama // logs',
 subtitle = '',
 width = math.floor(utils.clamp(ST.sw * 0.52, 420, 725)),
 height = math.floor(utils.clamp(ST.sh * 0.72, 300, 492)),
 theme = H.make_theme(),
 key = 'F8',
 follow_menu = false,
})
pcall(function() con_win:set_open(false) end)
function H.over_window(w, mx, my)
 local rect = ST.bounds[w]
 if not rect or not w:is_open() then return false end
 local x, y = w:get_position()
 return x and y and mx >= x and my >= y and mx < x + rect.w and my < y + rect.h
end
function H.resize_gui()
 ST.bounds = ST.bounds or {}
 local sw, sh = ST.sw, ST.sh
 local sc = utils.clamp(ST.sc, 0.95, 1.6) * (H.menu_scale or 1)
 local function fit(w, width, height)
  local ww = math.floor(math.min(math.max(1, sw - 12), width * sc))
  local wh = math.floor(math.min(math.max(1, sh - 12), height * sc))
  w:set_size(ww, wh)
  local x, y = w:get_position()
  local cx, cy = math.floor((sw - ww) / 2), math.floor((sh - wh) / 2)
  local old = ST.bounds[w]
  ST.bounds[w] = {w = ww, h = wh, x = cx, y = cy}
  if not old or (x == old.x and y == old.y) or type(x) ~= 'number' or type(y) ~= 'number' then x, y = cx, cy end
  w:set_position(utils.clamp(x, 0, sw - ww), utils.clamp(y, 0, sh - wh))
 end
 fit(win, 662, 512)
 fit(con_win, 828, 562)
 ST.resize = false
end
H.safe('size', H.resize_gui)
function H.ghost_group()
 local function element(value)
  local ghost = {}
  function ghost:get() return value end
  function ghost:set(new) value = new end
  function ghost:is_active() return false end
  function ghost:get_key() return 'None', 'Toggle' end
  function ghost:on_change() end
  function ghost:set_visible() end
  function ghost:set_label() end
  return ghost
 end
 local group = {}
 function group:toggle(_, options) return element(options.default) end
 function group:slider(_, _, _, default) return element(default) end
 function group:dropdown(_, _, default) return element(default) end
 function group:multiselect(_, _, default) return element(default) end
 function group:color(_, r, g, b, a) return element({r, g, b, a}) end
 function group:textbox(_, default) return element(default) end
 function group:keybind() return element(false) end
 function group:label() return element('') end
 function group:button() end
 return group
end
do
 local ghost = H.ghost_group()
 local t_rg = win:tab('Aimbot')
 H.t_rg = t_rg
 local world = win:tab('World'):group('Night & sky', 'left')
 H.t_ab = win:tab('Anti-aim')
local t_aa = H.t_ab
 local t_hd = win:tab('HUD')
 local t_ms = win:tab('Misc')
 H.t_res = win:tab('Resolver')
 H.t_bld = {group = function() return H.ghost_group() end}
 local g1 = t_rg:group('Helpers', 'left')
 UI.rg_en = g1:toggle('Helpers enabled', {default = false, flag = 'rg_en'})
 UI.rg_s1t = g1:toggle('Scout one-shot head', {default = false, flag = 'rg_s1t'})
 UI.rg_hp = g1:toggle('Prefer head', {default = false, flag = 'rg_hp'})
 UI.rg_wb = g1:toggle('Wallbang target priority', {default = false, flag = 'rg_wb'})
 UI.rg_hs = ghost:toggle('Auto hide shots', {default = false, flag = 'rg_hs'})
 UI.rg_dt = ghost:toggle('Auto double tap (SCAR/G3)', {default = false, flag = 'rg_dt'})
 UI.rg_thr = g1:toggle('Threat priority', {default = false, flag = 'rg_thr'})
 UI.rg_sg = g1:toggle('Spread guard', {default = false, flag = 'rg_sg'})
 UI.rg_vt = g1:toggle('No inaccurate shots on move', {default = false, flag = 'rg_vt'})
 UI.rg_bp = g1:toggle('Wallbang filter', {default = false, flag = 'rg_bp'})
 UI.rg_cl = g1:toggle('Low HP: target near crosshair', {default = false, flag = 'rg_cl', bind = 'None', mode = 'Always'})
 UI.rg_adv = ghost:toggle('Advanced settings', {default = false, flag = 'rg_adv'})
 UI.rg_md = ghost:toggle('Minimum damage override', {default = false, flag = 'rg_md', bind = 'V', mode = 'Hold'})
 UI.rg_mdv = ghost:slider('Override damage', 1, 100, 10, {step = 1, flag = 'rg_mdv'})
 UI.rg_bm = ghost:keybind('Force body aim', 'B', 'Toggle', {flag = 'rg_bm'})
 UI.rg_sf = ghost:keybind('Force safe point', 'N', 'Toggle', {flag = 'rg_sf'})
 local g2 = H.t_res:group('Resolver', 'left')
 UI.res_en = g2:toggle('Resolver', {default = false, flag = 'res_en'})
 UI.res_cv = g2:toggle('Learn from shots', {default = false, flag = 'res_cv'})
 local gr = H.t_res:group('Tuning', 'right')
 UI.res_side = gr:dropdown('Enemy side', {'Auto', 'Force left', 'Force right', 'Force center'}, 1, {flag = 'res_side'})
 UI.res_guess = gr:toggle('Guess before first miss', {default = false, flag = 'res_guess'})
 UI.res_mem = gr:slider('Remember hit angle (s)', 4, 40, 18, {step = 1, flag = 'res_mem'})
 gr:button('Reset resolver data', function() RES.players = {}; RES.pending = {} end)
 local gm = H.t_res:group('Miss actions', 'left')
 UI.res_body = gm:slider('Body aim after misses (0 off)', 0, 6, 0, {step = 1, flag = 'res_body'})
 UI.res_safe = gm:slider('Safe point after misses (0 off)', 0, 6, 0, {step = 1, flag = 'res_safe'})
 UI.res_hp = gm:slider('Body aim below HP (0 off)', 0, 100, 0, {step = 1, flag = 'res_hp'})
 UI.res_reset = gm:slider('Forget misses after (s)', 2, 30, 5, {step = 1, flag = 'res_reset'})
 UI.rg_lb = g1:toggle('Lethal body aim', {default = false, flag = 'rg_lb'})
 UI.rg_os = g1:toggle('On-shot backtrack', {default = false, flag = 'rg_os'})
 local gj = t_rg:group('Jump scout', 'right')
 UI.js_en = gj:toggle('Jump scout', {default = false, flag = 'js_en'})
 UI.js_mode = gj:dropdown('Air brake', {'on key', 'apex (no space)', 'off'}, 2, {flag = 'js_md'})
 UI.js_key = gj:keybind('Air brake key', 'LeftAlt', 'Hold', {flag = 'js_key'})
 UI.js_hc = gj:slider('In-air hit chance', 20, 80, 50, {step = 1, suffix = '%', flag = 'js_hc'})

-- ============================================================ Anti-aim (настройки в стиле Anti-Neverlose)
do
 local STATES = {'Shared', 'Standing', 'Moving', 'Air', 'Duck'}
 local PITCH = {'Down', 'Off', 'Up', 'Zero', 'Jitter', 'Random'}
 local MODS = {'Off (Static)', 'Center jitter', 'Offset jitter', 'Random', 'Spin', '3-way', '5-way', 'Sway', 'Asymmetric Tank'}
 local DMODES = {'Static', 'Jitter', 'Random', 'Opposite jitter', 'Sway', 'Asymmetric 58/32'}
 -- {yaw, mod, range, speed, dmode, side, amount}
 local function mk(mod, range, speed, dmode, side, amount) return {180, mod, range, speed, dmode, side, amount} end
 local PRESETS = {
  {name = 'Custom (manual)'},
  {name = 'Full Static', s = {mk(1, 0, 40, 1, 1, 58), mk(1, 0, 40, 1, 1, 58), mk(1, 0, 40, 1, 2, 58), mk(1, 0, 40, 1, 1, 58), mk(1, 0, 40, 1, 2, 58)}},
  {name = 'Godmode Static-Shift', s = {mk(3, 16, 40, 1, 1, 58), mk(3, 14, 40, 1, 1, 58), mk(3, 18, 45, 1, 2, 58), mk(2, 38, 50, 4, 1, 58), mk(3, 14, 40, 1, 2, 54)}},
  {name = 'Asymmetric Tank', s = {mk(9, 32, 45, 6, 1, 58), mk(9, 30, 45, 6, 1, 58), mk(9, 28, 50, 6, 2, 58), mk(2, 54, 60, 4, 1, 58), mk(9, 26, 40, 6, 2, 54)}},
  {name = 'Center jitter 58', s = {mk(2, 58, 40, 4, 1, 58), mk(2, 62, 40, 4, 1, 58), mk(2, 42, 40, 4, 1, 58), mk(4, 80, 40, 3, 1, 58), mk(2, 50, 40, 4, 1, 58)}},
  {name = 'Anti-brute 5-way', s = {mk(7, 86, 40, 6, 1, 58), mk(7, 92, 40, 6, 1, 58), mk(6, 64, 40, 4, 1, 58), mk(4, 110, 40, 3, 1, 58), mk(7, 68, 40, 6, 2, 58)}},
 }
 local names = {}
 for i, p in ipairs(PRESETS) do names[i] = p.name end

 local main = H.t_ab:group('Main AA', 'left')
 -- общий выключатель уже существует (UI.aa_en), создаём его здесь, чтобы был первым
 UI.aa_en = main:toggle('Lua anti-aim', {default = false, flag = 'aa_en'})
 local preset = main:dropdown('Preset', names, 1, {flag = 'nl_preset'})
 local cond = main:dropdown('Condition', STATES, 1)
 local base = main:dropdown('Yaw base', {'Backward', 'At target'}, 1, {flag = 'nl_base'})
 local desync = H.t_ab:group('Desync', 'right')
 local E = {}
 for i = 1, 5 do
  local f = 'nl' .. i .. '_'
  local e = {}
  if i > 1 then e.over = main:toggle('Override shared', {default = false, flag = f .. 'ov'}) end
  e.pitch = main:dropdown('Pitch', PITCH, 1, {flag = f .. 'pitch'})
  e.yaw = main:slider('Yaw offset', -180, 180, 180, {step = 1, suffix = '°', flag = f .. 'yaw'})
  e.mod = main:dropdown('Jitter mode', MODS, 1, {flag = f .. 'mod'})
  e.range = main:slider('Jitter range', 0, 180, 0, {step = 1, suffix = '°', flag = f .. 'range'})
  e.speed = main:slider('Spin / sway speed', 1, 100, 40, {step = 1, flag = f .. 'speed'})
  e.dmode = desync:dropdown('Mode', DMODES, 1, {flag = f .. 'dmode'})
  e.side = desync:dropdown('Side', {'Left', 'Right'}, 1, {flag = f .. 'side'})
  e.amount = desync:slider('Body yaw', 0, 58, 58, {step = 1, suffix = '°', flag = f .. 'amount'})
  E[i] = e
 end
 local rand = desync:slider('Randomize', 0, 30, 0, {step = 1, suffix = '°', flag = 'nl_rand'})

 local binds = H.t_ab:group('Binds & reactive', 'right')
 UI.aa_ml = binds:keybind('Manual left', 'Z', 'Toggle', {flag = 'aa_ml'})
 UI.aa_mr = binds:keybind('Manual right', 'C', 'Toggle', {flag = 'aa_mr'})
 UI.aa_mb = binds:keybind('Manual back', 'X', 'Toggle', {flag = 'aa_mb'})
 UI.aa_inv = binds:keybind('Inverter', 'Q', 'Toggle', {flag = 'aa_inv'})
 local swapHit = binds:toggle('Swap side on hit', {default = false, flag = 'nl_swap'})
 UI.ab_en = binds:toggle('Anti-bruteforce', {default = false, flag = 'ab_en'})
 UI.aa_fs = binds:toggle('Freestanding', {default = false, flag = 'aa_fs'})
 UI.aa_bs = binds:toggle('Anti-backstab', {default = false, flag = 'aa_bs'})
 UI.aa_use = binds:toggle('Disable on use (E)', {default = false, flag = 'aa_use'})

 local lag = H.t_ab:group('Fake lag', 'left')
 UI.aa_fl = lag:toggle('Fake lag', {default = false, flag = 'aa_lfl'})
 UI.aa_fll = lag:slider('Limit', 1, 15, 10, {step = 1, flag = 'nl_fll'})
 local variance = lag:slider('Variance', 0, 6, 2, {step = 1, flag = 'nl_flv'})

 local anti = H.t_ab:group('Anti-resolver', 'left')
 H.rs_on = anti:toggle('Shift angle every round', {default = false, flag = 'rs_on'})
 H.rs_yaw = anti:slider('Yaw shift range', 0, 35, 12, {step = 1, suffix = '°', flag = 'rs_yaw'})
 local rsSide = anti:toggle('Invert side & body yaw', {default = false, flag = 'nl_rside'})
 local rsMod = anti:toggle('Switch jitter modifier', {default = false, flag = 'nl_rmod'})

 local dg = H.t_ab:group('Defensive', 'right')
 local dOn = dg:toggle('Defensive AA', {default = false, flag = 'nl_def'})
 local dDt = dg:toggle('Only with active DT', {default = false, flag = 'nl_def_dt'})
 local dWhere = dg:dropdown('State', {'Air only', 'Air + Moving', 'Always'}, 1, {flag = 'nl_def_st'})
 local dPitch = dg:slider('Defensive pitch', -89, 89, -89, {step = 1, suffix = '°', flag = 'nl_def_p'})
 local dYaw = dg:slider('Defensive yaw', -180, 180, 135, {step = 1, suffix = '°', flag = 'nl_def_y'})
 local dChaos = dg:slider('Chaos', 0, 100, 65, {step = 1, suffix = '%', flag = 'nl_def_c'})
 local dPat = dg:dropdown('Pattern', {'Choke cycle', 'Fast 4/2', 'Normal 8/3', 'Random'}, 1, {flag = 'nl_def_pat'})

 local applied, shown = 1, {}
 local function show(el, v)
  if el and shown[el] ~= v then shown[el] = v; el:set_visible(v) end
 end
 local function apply(i)
  local p = PRESETS[i]
  if not (p and p.s) then return end
  for st = 1, 5 do
   local v, e = p.s[st], E[st]
   if e.over then e.over:set(true) end
   e.pitch:set(1); e.yaw:set(v[1]); e.mod:set(v[2]); e.range:set(v[3]); e.speed:set(v[4])
   e.dmode:set(v[5]); e.side:set(v[6]); e.amount:set(v[7])
  end
  rand:set(0)
 end
 local function refresh()
  if ST.standby then return end
  -- пресет применяется сразу при выборе, ползунки показывают новые значения
  local pick = preset:get()
  if pick ~= applied then applied = pick; apply(pick) end
  local c = cond:get()
  for i = 1, 5 do
   local e = E[i]
   local open = i == c and (i == 1 or e.over:get())
   show(e.over, i == c)
   for _, k in ipairs({'pitch', 'yaw', 'mod', 'range', 'speed', 'dmode', 'side', 'amount'}) do show(e[k], open) end
  end
 end
 -- после загрузки конфига не затираем ваши правки пресетом
 function H.aa_loaded() applied = preset:get() end
 refresh()
 client.every(0.1, refresh)

 H.nl = {E = E, base = base, rand = rand, swapHit = swapHit, rsSide = rsSide, rsMod = rsMod, variance = variance,
  dOn = dOn, dDt = dDt, dWhere = dWhere, dPitch = dPitch, dYaw = dYaw, dChaos = dChaos, dPat = dPat}
end
 local g3 = ghost
 UI.aa_fs_yaw = g3:toggle('Freestanding yaw (90°)', {default = false, flag = 'aa_fsy'})
 UI.aa_ps = g3:toggle('Protect on reload', {default = false, flag = 'aa_ps'})
 UI.aa_dg = g3:toggle('Delta guard', {default = false, flag = 'aa_dg'})
 UI.aa_pj = g3:toggle('Prime jitter', {default = false, flag = 'aa_pj'})
 UI.aa_def = g3:toggle('Defensive pitch', {default = false, flag = 'aa_def'})
 UI.aa_jit_st = g3:slider('Standing jitter', 0, 60, 18, {step = 1, suffix = '°', flag = 'aa_jst'})
 UI.aa_jit_mv = g3:slider('Moving jitter', 0, 70, 28, {step = 1, suffix = '°', flag = 'aa_jmv'})
 UI.aa_jit_air = g3:slider('In-air jitter', 0, 80, 40, {step = 1, suffix = '°', flag = 'aa_jar'})
 UI.aa_jit_duck = g3:slider('Crouch jitter', 0, 60, 20, {step = 1, suffix = '°', flag = 'aa_jdk'})
   UI.mv_bh = ghost:toggle('Bunny hop', {default = false, flag = 'mv_bh'})
 UI.mv_as = ghost:toggle('Air strafe', {default = false, flag = 'mv_as'})
 UI.qp_en = ghost:toggle('Quick peek', {default = false, flag = 'qp_en', bind = 'CapsLock', mode = 'Hold'})
 UI.mv_ps = ghost:toggle('Quick stop on peek', {default = false, flag = 'mv_ps'})
 local g5 = ghost
 UI.v_night = world:toggle('Night mode', {default = false, flag = 'v_nt'})
 UI.v_ev = world:slider('Brightness', -25, 0, -14, {step = 1, flag = 'v_ev'})
 UI.v_sky = world:dropdown('Skybox', {'off', 'night', 'space', 'galaxy', 'sunset'}, 1, {flag = 'v_sky'})
 UI.v_bloom = world:toggle('Bloom', {default = false, flag = 'world_bloom'})
 UI.v_bloom:on_change(function() H.mark_vis_dirty() end)
 UI.v_glow = g5:toggle('Model & hand glow', {default = false, flag = 'v_gl'})
 UI.v_smk = g5:toggle('Remove smoke', {default = false, flag = 'v_smk'})
 UI.v_acc = t_ms:group('Theme', 'left'):color('Accent color', 168, 15, 34, 255, {flag = 'v_acc'})
 UI.v_cvis = g5:color('Visible chams', 238, 238, 240, 255, {flag = 'v_cv'})
 UI.v_cxqz = g5:color('Hidden chams', 70, 70, 76, 235, {flag = 'v_cx'})
 UI.v_cgl = g5:color('Glow color', 255, 255, 255, 255, {flag = 'v_cg'})
 UI.v_chnd = g5:color('Hands & weapon chams', 40, 40, 45, 235, {flag = 'v_ch'})
 UI.v_trc = g5:color('Tracer color', 238, 238, 242, 215, {flag = 'v_trc'})
 local g6 = ghost
 UI.c_tp = g6:toggle('Third person', {default = false, flag = 'c_tp'})
 UI.c_m3 = g6:toggle('Middle click toggle', {default = false, flag = 'c_m3'})
 UI.c_alt = g6:keybind('Third person alt key', 'None', 'Toggle', {flag = 'c_alt'})
 UI.c_native = g6:toggle('Sync game third person', {default = false, flag = 'c_native'})
 UI.c_fake = g6:toggle('Fake pose', {default = false, flag = 'c_fake'})
 UI.c_sm = g6:toggle('Smooth camera', {default = false, flag = 'c_sm'})
 UI.c_dst = g6:slider('Third person distance', 55, 200, 110, {step = 5, flag = 'c_dst'})
 UI.c_col = g6:toggle('Camera collision', {default = false, flag = 'c_col'})
 UI.c_fov = g6:slider('Field of view', 80, 135, 112, {step = 1, flag = 'c_fov'})
 UI.vm_fov = g6:slider('Viewmodel FOV', 50, 130, 98, {step = 1, flag = 'vm_fov'})
 UI.vm_x = g6:slider('Viewmodel X', -24, 24, 0, {step = 1, flag = 'vm_x'})
 UI.vm_y = g6:slider('Viewmodel Y', -24, 24, 0, {step = 1, flag = 'vm_y'})
 UI.vm_z = g6:slider('Viewmodel Z', -24, 24, 0, {step = 1, flag = 'vm_z'})
 UI.v_tr = ghost:toggle('', {default = false})
 local gv = t_hd:group('Visuals', 'right')
 UI.v_wf = gv:toggle('Hit wireframe', {default = false, flag = 'v_wf'})
 UI.v_hm = gv:toggle('Hit marker', {default = false, flag = 'v_hm'})
 UI.v_dmg = g6:toggle('Damage numbers', {default = false, flag = 'v_dmg'})
 UI.v_osa = g6:toggle('Enemy arrows', {default = false, flag = 'v_osa'})
 UI.v_nade = gv:toggle('Grenade warning', {default = false, flag = 'v_nd'})
 local g7 = ghost
 UI.kb_en = gv:toggle('Keybind list', {default = false, flag = 'kb_en'})
 UI.wm_en = g7:toggle('Watermark', {default = false, flag = 'wm_en'})
 UI.wm_i = g7:multiselect('Watermark items', {'Drama', 'clantag', 'fps', 'ms', 'tick', 'time'},
  {true, false, true, true, false, false}, {flag = 'wm_i'})
 UI.v_ind = g7:toggle('Indicators', {default = false, flag = 'v_ind'})
 UI.v_arr = g7:toggle('Anti-aim arrows', {default = false, flag = 'v_arr'})
 UI.v_log = g7:toggle('Hit log', {default = false, flag = 'v_log'})
 UI.v_bomb = gv:toggle('Bomb timer', {default = false, flag = 'v_bmb'})
 H.kill_fx = gv:toggle('Kill effect', {default = false, flag = 'kill_fx'})
 H.hit_ring = gv:toggle('Hit ring', {default = false, flag = 'hit_ring'})
 UI.fx_style = gv:dropdown('Effect style', {'White hitboxes', 'Skeleton', 'Boxes', 'Dots'}, 1, {flag = 'fx_style2'})
 UI.kill_type = gv:dropdown('Kill effect type', {'Wireframe', 'Neon', 'Angel', 'Bomb'}, 1, {flag = 'kill_type'})
 UI.fx_kill_max = gv:slider('Kill silhouettes (1 = full)', 1, 2, 2, {step = 1, flag = 'fx_kill_max'})
 UI.fx_kill_time = gv:slider('Kill effect time (x0.1s)', 5, 50, 30, {step = 1, flag = 'fx_kill_time2'})
 UI.fx_hit_time = gv:slider('Hit effect time (x0.1s)', 3, 20, 7, {step = 1, flag = 'fx_hit_time'})
 local gt = t_hd:group('Bullet tracers', 'left')
 UI.v_tr = gt:toggle('3D tracers', {default = false, flag = 'v_tr3'})
 UI.tr_time = gt:slider('Tracer time (x0.1s)', 3, 60, 15, {step = 1, flag = 'tr_time'})
 UI.tr_width = gt:slider('Tracer width', 1, 4, 1, {step = 1, flag = 'tr_width2'})
 UI.tr_color = gt:color('Tracer color', 255, 255, 255, 255, {flag = 'tr_color2'})
 UI.v_dim = g7:toggle('Menu background dim', {default = false, flag = 'v_dim'})
 UI.v_snow = g7:toggle('December snow', {default = false, flag = 'v_snw'})
 g7:button('Reset panel positions', function()
  ST.kb_nx, ST.kb_ny = 0.01, 0.34
  ST.wm_nx, ST.wm_ny = 0.99, 0.015
  UI.th_x:set(820); UI.th_y:set(560)
  storage.set('bw_kb_pos', {ST.kb_nx, ST.kb_ny})
  storage.set('bw_wm_pos', {ST.wm_nx, ST.wm_ny})
 end)
 local th = t_hd:group('Target HUD', 'left')
 UI.th_on = th:toggle('Target HUD', {default = false, flag = 'th_on'})
 UI.th_x = th:slider('Target HUD X', 0, 1000, 820, {step = 1, flag = 'th_x'})
 UI.th_y = th:slider('Target HUD Y', 0, 1000, 560, {step = 1, flag = 'th_y'})
 local ind = t_hd:group('AA indicator', 'right')
 H.ind_on = ind:toggle('AA indicator', {default = false, flag = 'ind_on'})
 H.ind_y = ind:slider('AA indicator offset', 10, 120, 22, {step = 1, flag = 'ind_y'})
-- DT / MD под индикатором антиаимов. Отдельная функция, чтобы не упереться в лимит локальных переменных.
;(function()

local dt_a, md_a = 0, 0
local dt_on, md_on, md_val = false, false, nil
local dt_ready, dt_fill = false, 0
local dt_start, dt_time = nil, 1.15 -- начало зарядки и её длительность, сек (уточняется по факту)
local on = {} -- HS, FD, BAIM, SAFE, PEEK, FS
local alpha = {} -- плавность каждой строки
local note_text, note_at = '', -10
local weapon, keys, next_poll, next_keys = '', {}, 0, 0

local WEAPONS = {
 {'scout', {'ssg', 'scout'}}, {'awp', {'awp'}}, {'auto', {'scar', 'g3sg'}},
 {'revolver', {'revolver', 'r8'}}, {'deagle', {'deagle', 'desert'}},
 {'pistol', {'glock', 'usp', 'p250', 'p2000', 'five', 'tec', 'cz75', 'elite', 'dual'}},
}

local function current_weapon()
 local ok, w = pcall(entity.get_local_weapon)
 if not ok or type(w) ~= 'table' then return '' end
 local s = string.lower(tostring(w.name or w.Name or '') .. ' ' .. tostring(w.model or ''))
 for _, item in ipairs(WEAPONS) do
  for _, word in ipairs(item[2]) do
   if string.find(s, word, 1, true) then return item[1] end
  end
 end
 return ''
end

local function read(key)
 local ok, v = pcall(ui.get_setting, key)
 if ok then return v end
end

-- бинд относится к текущему оружию (или это общий бинд)
local function mine(key)
 local group = string.match(key, '^Rage%.(%a+)%.')
 return group == nil or group == weapon
end

-- значение миндамага при включённом оверрайде
local function override_value()
 local prefix = weapon ~= '' and ('Rage.' .. weapon .. '.') or 'Rage.'
 for _, key in ipairs(keys) do
  if string.sub(key, 1, #prefix) == prefix and not string.find(string.sub(key, #prefix + 1), '.', 1, true) then
   local low = string.lower(string.sub(key, #prefix + 1))
   if low ~= 'mindamage' and string.find(low, 'damage', 1, true) then
    local v = read(key)
    if type(v) == 'number' then return v end
   end
  end
 end
 return read(prefix .. 'minDamage') or read('Rage.minDamage')
end

local function poll(now)
 local dt_bind = false
 weapon = current_weapon()
 if #keys == 0 and now >= next_keys then
  next_keys = now + 1
  local ok, list = pcall(ui.list_settings, 'Rage.')
  if ok and type(list) == 'table' then
   for k, v in pairs(list) do
    local key = type(v) == 'string' and v or k
    if type(key) == 'string' then table.insert(keys, key) end
   end
  end
 end

 local ok_s, status = pcall(exploits.get_status)
 status = ok_s and type(status) == 'table' and status or {}
 on.HS = status.hide_shots == true
 on.FD = status.fake_duck == true
 on.BAIM, on.SAFE, on.FS = CFG.rg_bm == true, CFG.rg_sf == true, ST.fs ~= 0
 on.PEEK = (CFG.qp_on and CFG.qp_en) == true

 md_on = false
 local ok_b, binds = pcall(ui.get_binds)
 if ok_b and type(binds) == 'table' then
  for _, b in pairs(binds) do
   local key = tostring(b.key or '')
   if b.active and b.enabled ~= false and mine(key) then
    local low = string.lower(key)
    if string.find(low, 'damageoverridekey', 1, true) then md_on = true
    elseif string.find(low, 'doubletapkey', 1, true) then dt_bind = true
    elseif string.find(low, 'forcebody', 1, true) then on.BAIM = true
    elseif string.find(low, 'forcesafe', 1, true) then on.SAFE = true
    elseif string.find(low, 'quickpeek', 1, true) then on.PEEK = true
    elseif string.find(low, 'freestand', 1, true) then on.FS = true
    end
   end
  end
 end
 if md_on then md_val = override_value() end

 -- игра не отдаёт плавный прогресс, поэтому полоска идёт по таймеру и доходит до конца по 'ready'
 dt_on = dt_bind or status.double_tap ~= nil
 dt_ready = status.double_tap == 'ready'
 if not dt_on then
  dt_start = nil
 elseif dt_ready then
  local took = dt_start and now - dt_start
  if took and took > 0.7 and took < 2 then dt_time = took end
  dt_start = nil
 elseif not dt_start then
  dt_start = now
 end
end

local widths, cached = {}, 0

local function width(text)
 local w = widths[text]
 if not w then
  if cached > 300 then widths, cached = {}, 0 end
  w = renderer.measure_text((string.gsub(text, ' ', 'i')), 13, 'ui_bold')
  widths[text], cached = w, cached + 1
 end
 return w
end

-- тёмно-красный перелив по буквам
local function shimmer(cx, y, label, alpha, now)
 if alpha < 0.02 then return end
 local x = cx - math.floor(width(label) / 2)
 for i = 1, #label do
  local wave = (math.sin(now * 4 - i * 0.7) * 0.5 + 0.5) ^ 2
  renderer.text_ex(x + width(string.sub(label, 1, i - 1)), y, string.sub(label, i, i), {
   font = 'ui_bold', size = 13, outline = true,
   color = {math.floor(120 + 125 * wave), math.floor(8 + 45 * wave), math.floor(20 + 45 * wave), math.floor(255 * alpha)}})
 end
end

client.set_event_callback('paint', function()
 if ST.standby or win:is_open() or not CFG.v_ind or not ST.ind_bottom then return end
 local me = entity.get_local_player()
 if not me or ui.is_menu_open() then return end
 local player = entity.get(me)
 if player and player.health and player.health <= 0 then return end

 local now = globals.realtime()
 if now >= next_poll then
  next_poll = now + 0.03
  poll(now)
 end

 local k = 1 - math.exp(-globals.frametime() * 12)
 local x, y = ST.ind_x, ST.ind_bottom
 -- считается каждый кадр, чтобы полоска шла без рывков
 if dt_ready then dt_fill = 1
 elseif dt_start then dt_fill = math.min(0.97, (now - dt_start) / dt_time)
 elseif dt_on then dt_fill = 0 end
 local value = tonumber(md_val)
 local md_text = 'MD ' .. (value and (value > 100 and 'HP' or tostring(math.floor(value + 0.5))) or '-')

 -- строка плавно появляется и раздвигает те, что ниже
 local function row(id, visible, label, dim, extra)
  local a = alpha[id] or 0
  a += ((visible and 1 or 0) - a) * k
  alpha[id] = a
  local top = y + math.floor((1 - a) * 6 + 0.5)
  shimmer(x, top, label, a * (dim or 1), now)
  y += math.floor((14 + (extra or 0)) * a + 0.5)
  return a, top
 end

 local age = now - note_at
 shimmer(x, y, note_text, utils.clamp(math.min(age / 0.15, (1.3 - age) / 0.35), 0, 1), now)
 y += 16

 row('MD', md_on, md_text)
 local a, top = row('DT', dt_on, 'DT', dt_ready and 1 or 0.55, 3)
 if a >= 0.02 then -- полоска заряда
  renderer.rectangle(x - 12, top + 15, 24, 2, 26, 26, 30, math.floor(220 * a))
  if dt_fill > 0 then
   renderer.rectangle(x - 12, top + 15, math.floor(24 * dt_fill + 0.5), 2, 200, 24, 45, math.floor(255 * a))
  end
 end
 for _, id in ipairs({'HS', 'FD', 'BAIM', 'SAFE', 'PEEK', 'FS'}) do row(id, on[id], id) end
end)

client.set_event_callback('player_hurt', function(e)
 if e.attacker == entity.get_local_player() and (e.damage or 0) > 0 then
  local part = H.ngrp(e.group)
  note_text = 'HIT ' .. (part and string.upper(part) .. ' ' or '') .. '-' .. math.floor(e.damage)
  note_at = globals.realtime()
 end
end)

client.set_event_callback('aim_miss', function(e)
 local reason = C.rsn[tonumber(e.missReason) or 0] or e.reason
 if not reason or reason == '' then reason = 'unknown' end
 note_text, note_at = 'MISS: ' .. string.upper(tostring(reason)), globals.realtime()
end)
end)()
 local g8 = ghost
 UI.v_snd = g8:toggle('Enable sounds', {default = false, flag = 'v_snd'})
 UI.v_vol = g8:slider('Volume', 0, 200, 100, {step = 5, suffix = '%', flag = 'v_vol'})
 UI.snd_pre = g8:dropdown('Sound pack', {'skeet / fatality', 'bell / fatality', 'beep / chime', 'custom'}, 1)
 UI.snd_hit = g8:textbox('Hit sound ID', CFG.snd_hit, {placeholder = 'roblox audio id', flag = 's_hit'})
 UI.snd_hs = g8:textbox('Headshot sound ID', CFG.snd_hs, {placeholder = 'roblox audio id', flag = 's_hs'})
 UI.snd_kl = g8:textbox('Kill sound ID', CFG.snd_kill, {placeholder = 'roblox audio id', flag = 's_kl'})
 g8:button('Test hit sound', function() H.play_id(CFG.snd_hit) end)
 g8:button('Test headshot sound', function() H.play_id(CFG.snd_hs) end)
 g8:button('Test kill sound', function() H.play_id(CFG.snd_kill) end)
 local g9 = ghost
 UI.t_en = g9:toggle('Enabled', {default = false, flag = 't_en'})
 UI.t_txt = g9:textbox('Tag text', 'but worked?', {placeholder = 'but worked?', flag = 't_txt'})
 UI.t_st = g9:dropdown('Tag animation', {'typewriter', 'glitch', 'static'}, 1, {flag = 't_st'})
 UI.t_stat = g9:label('off')
 UI.g_cfg = t_ms:group('Config', 'right')
 do
  local sizes = {0.8, 0.9, 1, 1.15, 1.3}
  local look = t_ms:group('Menu', 'left')
  local size = look:dropdown('Menu size', {'80%', '90%', '100%', '115%', '130%'}, 3, {flag = 'menu_size'})
  local mine = t_ms:group('My Lua configs', 'right')
  local slot = mine:dropdown('Slot', {'Standing', 'Under walls', 'Air', 'Shift', 'Custom 1', 'Custom 2'}, 1)
  mine:button('Save to slot', function()
   storage.set('drama_slot_' .. slot:get(), win:export())
   gui.notify('saved', {title = 'Drama', duration = 2})
  end)
  mine:button('Load slot', function()
   local data = storage.get('drama_slot_' .. slot:get())
   if type(data) ~= 'table' then return gui.notify('slot is empty', {title = 'Drama', duration = 2}) end
   local keep = size:get()
   win:import(data)
   H.aa_loaded()
   size:set(keep)
   H.sync_all_cfg()
   gui.notify('loaded', {title = 'Drama', duration = 2})
  end)
  local applied = 1
  client.every(0.2, function()
   local k = sizes[size:get()] or 1
   if k == applied or ST.standby then return end
   applied, H.menu_scale = k, k
   H.safe('theme', H.apply_theme)
   H.safe('size', H.resize_gui)
  end)
 end
 local t_op = win:tab('Optimization')
 local o1 = t_op:group('FPS boost', 'left')
 H.opt = {
  chams = o1:toggle('Disable chams & glow', {default = false, flag = 'opt_chams'}),
  weather = o1:toggle('Disable weather, fog & blur', {default = false, flag = 'opt_weather'}),
  bloom = o1:toggle('Disable bloom', {default = false, flag = 'opt_bloom'}),
  world = o1:toggle('Disable night mode & sky', {default = false, flag = 'opt_world'}),
  scan = o1:toggle('Rare wall scan', {default = false, flag = 'opt_scan'}),
  calc = o1:toggle('Light calculations', {default = false, flag = 'op_calc'}),
  fx = o1:toggle('Disable effects', {default = false, flag = 'opt_fx'}),
  lite = ghost:toggle('', {default = false}),
  esp = ghost:toggle('', {default = false}),
 }
 local ct1 = con_win:tab('stats')
 local ct3 = con_win:tab('history')
 local ct2 = con_win:tab('export')
 local cl = ct1:group('session', 'left')
 CON.kd = cl:label('')
 CON.comb = cl:label('')
 CON.perf = cl:label('')
 CON.last = cl:label('')
 local diag = ct1:group('camera & performance', 'left')
 CON.cam = diag:label('')
 CON.cost = diag:label('')
 CON.limits = diag:label('')
 CON.init = diag:label('')
 CON.cl = diag
 local cr = ct1:group('accuracy', 'right')
 CON.wep = cr:label('')
 CON.res = cr:label('')
 CON.miss = cr:label('')
 CON.ht = cr:label('')
 CON.sp = cr:label('')
 CON.sg = cr:label('')
 local scan = ct1:group('target scan', 'right')
 CON.rst = scan:label('')
 CON.aa = scan:label('')
 local deaths = ct3:group('last deaths', 'left')
 local shots = ct3:group('last shots', 'right')
 CON.d, CON.s = {}, {}
 for i = 1, 5 do CON.d[i] = deaths:label('') end
 for i = 1, 7 do CON.s[i] = shots:label('') end
 local cpl = ct2:group('report', 'left')
 CON.report = {}
 cpl:button('Update snapshot', function() H.refresh_con(true) end)
 for i = 1, 8 do CON.report[i] = cpl:textbox('part ' .. i, '') end
 local cpr = ct2:group('history', 'right')
 CON.ed, CON.es = {}, {}
 for i = 1, 5 do CON.ed[i] = cpr:textbox('death ' .. i, '') end
 for i = 1, 7 do CON.es[i] = cpr:textbox('shot ' .. i, '') end
 local keys = con_win:tab('keys')
 CON.keys = {}
 local left = keys:group('game settings', 'left')
 local right = keys:group('display settings', 'right')
 left:button('Scan keys', function() H.scan_keys() end)
 for _, pref in ipairs({'Rage.', 'AA.', 'Misc.', 'Visuals.', 'World.'}) do
  local group = (pref == 'Rage.' or pref == 'AA.') and left or right
  local rows = {}
  for i = 1, 4 do
   rows[i] = group:textbox(string.lower(string.sub(pref, 1, -2)) .. ' ' .. i, '')
   rows[i]:set_visible(false)
  end
  CON.keys[pref] = rows
 end
end
-- ================= КОНСТРУКТОР AA (перенесён из Elysium) =================
do
local AA_CONDS={'Global','Standing','Moving','Slow motion','Crouching','Crouch moving','In air','Air crouching'}
local AA_FIELDS={
 {k='ov',t='toggle',label='Override condition',def=false},
 {k='pitch',t='dd',label='Pitch',opts={'Off','Down','Up','Zero','Jitter','Random'},def=2},
 {k='base',t='dd',label='Yaw base',opts={'At targets','Local view','Forward (legit)'},def=1},
 {k='yl',t='slider',label='Yaw left',min=-180,max=180,def=0},
 {k='yr',t='slider',label='Yaw right',min=-180,max=180,def=0},
 {k='mod',t='dd',label='Yaw modifier',opts={'Off','Center','Offset','Random','3-way','5-way','Spin'},def=2},
 {k='range',t='slider',label='Modifier range',min=0,max=180,def=40},
 {k='delay',t='slider',label='Delay (packets)',min=1,max=10,def=2},
 {k='rdelay',t='toggle',label='Random delay',def=false},
 {k='body',t='dd',label='Body yaw',opts={'Off','Static','Jitter','Random'},def=3},
 {k='bside',t='dd',label='Static side',opts={'Left','Right'},def=1},
 {k='bl',t='slider',label='Body limit left',min=0,max=58,def=58},
 {k='br',t='slider',label='Body limit right',min=0,max=58,def=58},
 {k='fl',t='dd',label='Amount',opts={'Default','Static','Fluctuate','Random'},def=1},
 {k='fll',t='slider',label='Limit',min=1,max=14,def=6},
 {k='dmode',t='dd',label='Defensive',opts={'Off','Always','When visible'},def=1},
 {k='dpitch',t='dd',label='Defensive pitch',opts={'Off','Up','Zero','Up / down','Random','Custom'},def=4},
 {k='dyaw',t='dd',label='Defensive yaw',opts={'Off','Sideways','Random','Spin','Flip','Custom'},def=3},
 {k='dfreq',t='slider',label='Defensive every N packets',min=2,max=16,def=6},
 {k='dhold',t='slider',label='Defensive length (packets)',min=1,max=4,def=1},
}
local AA_PRESETS={
{name='Defensive',desc='Irregular jitter + head flicks up / down and left / right when an enemy can see you.',
shared={mod=2,range=34,delay=2,rdelay=true,body=3,yl=-4,yr=6,dmode=3,dpitch=4,dyaw=3,dfreq=5,dhold=2},
[2]={range=22,delay=3,dyaw=2,dfreq=6},[3]={range=40,bl=52,br=52,dfreq=4},[4]={mod=5,range=36,dfreq=5},
[5]={range=18,delay=3,body=2,bside=1,dpitch=2,dyaw=2,dfreq=6},[6]={range=26,dfreq=5},
[7]={mod=6,range=62,delay=1,body=4,dmode=2,dfreq=3,dyaw=4},[8]={mod=5,range=48,delay=1,body=4,dmode=2,dfreq=3}},
{name='Defensive Delayed',desc='Like Defensive, but slower: each side and each head flick is held longer, calm in the air.',
shared={mod=2,range=34,delay=3,rdelay=true,body=3,yl=-4,yr=6,dmode=3,dpitch=4,dyaw=2,dfreq=9,dhold=3},
[2]={range=22,delay=4,dfreq=10},[3]={range=40,bl=52,br=52,dfreq=8},[4]={mod=5,range=36,dfreq=9},
[5]={range=18,delay=4,body=2,bside=1,dpitch=2,dfreq=10},[6]={range=26,dfreq=9},
[7]={range=46,delay=3,body=3,dmode=2,dfreq=7,dhold=3},[8]={range=40,delay=3,body=3,dmode=2,dfreq=7,dhold=3}},
{name='Defensive Flick',desc='Frequent short flicks: the head keeps jumping sideways and up.',
shared={mod=2,range=28,delay=2,rdelay=true,body=3,dmode=2,dpitch=2,dyaw=2,dfreq=3,dhold=1},
[3]={range=36},[7]={mod=6,range=60,delay=1,body=4,dyaw=3,dpitch=4,dfreq=2},[8]={mod=5,range=50,delay=1,body=4,dfreq=2}},
{name='Defensive Pitch',desc='Body and yaw stay calm, the pitch keeps switching up / down.',
shared={mod=2,range=20,delay=3,rdelay=true,body=2,bside=1,dmode=2,dpitch=4,dyaw=1,dfreq=3,dhold=2},
[3]={body=3,range=30},[7]={mod=5,range=40,body=4,dpitch=5,dfreq=2}},
{name='Defensive Spin',desc='Short spins of the head with random pitch when you are seen.',
shared={mod=2,range=30,delay=2,rdelay=true,body=3,dmode=3,dpitch=5,dyaw=4,dfreq=4,dhold=3},
[7]={mod=6,range=70,delay=1,body=4,dmode=2,dfreq=3}},
{name='Defensive Peek',desc='Quiet until an enemy sees you, then hard flicks every few packets.',
shared={mod=2,range=24,delay=2,rdelay=true,body=3,dmode=3,dpitch=4,dyaw=5,dfreq=3,dhold=2},
[3]={range=34,dyaw=3},[7]={mod=6,range=64,delay=1,body=4,dmode=2,dyaw=3,dfreq=2}},
{name='Matchmaking',desc='Calm and steady: small jitter, static body on the ground.',
shared={mod=2,range=18,delay=1,rdelay=false,body=2,bside=1},
[3]={range=26,body=3,bl=46,br=46},[4]={range=14},[5]={mod=1,bside=2},[7]={range=34,body=3,dmode=3,dpitch=3,dyaw=2,dfreq=8},[8]={range=30,body=3}},
{name='Public',desc='Chaotic, for full public servers: random yaw, body and flicks.',
shared={mod=4,range=60,delay=2,rdelay=true,body=4,dmode=3,dpitch=5,dyaw=3,dfreq=5,dhold=1},
[2]={range=48},[3]={mod=6,range=70,delay=1},[5]={range=40,body=3},[7]={mod=6,range=84,delay=1,dmode=2,dfreq=3},[8]={mod=6,range=76,delay=1,dmode=2}},
{name='Public Delayed',desc='Like Public, but slower: random yaw and body held longer, fewer and longer flicks.',
shared={mod=4,range=60,delay=4,rdelay=true,body=4,dmode=3,dpitch=5,dyaw=3,dfreq=9,dhold=3},
[2]={range=48},[3]={mod=6,range=70,delay=3},[5]={range=40,body=3},
[7]={range=70,delay=3,dmode=2,dfreq=7},[8]={range=64,delay=3,dmode=2,dfreq=7}},
{name='Jitter',desc='Classic center jitter, body flips with it.',
shared={mod=2,range=60,delay=1,rdelay=false,body=3},[7]={range=70}},
{name='Wide jitter',desc='Very wide center jitter.',
shared={mod=2,range=96,delay=1,rdelay=false,body=3},[5]={range=70}},
{name='Delayed jitter',desc='Holds each side for a few packets, irregularly.',
shared={mod=2,range=52,delay=4,rdelay=true,body=3},[7]={delay=2}},
{name='L/R jitter',desc='A different yaw for each body side.',
shared={mod=1,yl=-24,yr=36,delay=1,rdelay=false,body=3},[3]={yl=-18,yr=30},[7]={yl=-30,yr=40}},
{name='3-way',desc='Three yaw positions in turn.',
shared={mod=5,range=60,delay=1,rdelay=false,body=3},[7]={range=74}},
{name='5-way',desc='Five yaw positions in turn, random body, sideways flicks when seen.',
shared={mod=6,range=80,delay=1,rdelay=false,body=4,dmode=3,dpitch=3,dyaw=2,dfreq=8},[5]={range=56}},
{name='Static',desc='No jitter, static body; anti-brute flips it, a flip when someone sees you.',
shared={mod=1,delay=1,rdelay=false,body=2,bside=1,dmode=3,dpitch=2,dyaw=5,dfreq=7,dhold=1},[3]={bl=50,br=50}},
{name='Random',desc='Random yaw, body and flicks with irregular timing.',
shared={mod=4,range=80,delay=1,rdelay=true,body=4,dmode=2,dpitch=5,dyaw=3,dfreq=4}},
{name='Spin',desc='A slow spin (just for fun).',
shared={mod=7,range=24,delay=1,rdelay=false,body=3}},
{name='Sideways',desc='Turned sideways to the enemy, small jitter.',
shared={mod=2,range=16,yl=90,yr=90,delay=2,rdelay=true,body=2,bside=2}},
{name='Legit',desc='Angles follow your view, only the body desyncs.',
shared={pitch=1,base=3,mod=1,delay=1,rdelay=false,body=2,bside=1}},
{name='Jumpscout',desc='Tight on the ground, wild in the air with flicks: for scout duels.',
shared={mod=2,range=28,delay=2,rdelay=true,body=3},
[7]={mod=6,range=90,delay=1,body=4,dmode=2,dpitch=4,dyaw=3,dfreq=3,dhold=1},[8]={mod=5,range=70,delay=1,body=4,dmode=2,dpitch=4,dyaw=3,dfreq=3}},
{name='Fake lag',desc='Jitter with fluctuating fake lag while moving, flicks when seen.',
shared={mod=2,range=44,delay=2,rdelay=true,body=3,fl=3,fll=12,dmode=3,dpitch=2,dyaw=2,dfreq=6},[2]={fl=1},[5]={fl=1},[7]={fl=2,fll=14}},
}
local names={}
for i,p in ipairs(AA_PRESETS) do names[i]=p.name end

local tab=H.t_bld
local edit=tab:group('Anti-aimbot angles','left')
local main=tab:group('Other','right')
local use=main:toggle('Builder enabled',{default=false,flag='bld_on'})
local preset=main:dropdown('Builder preset',names,1,{flag='bld_pre'})
local condEl=edit:dropdown('Condition',AA_CONDS,1)
local sectionEl=edit:dropdown('Section',{'Angles','Body yaw','Defensive','Fake lag'},1)
local SECTIONS={pitch=1,base=1,yl=1,yr=1,mod=1,range=1,delay=1,rdelay=1,body=2,bside=2,bl=2,br=2,
 dmode=3,dpitch=3,dyaw=3,dfreq=3,dhold=3,fl=4,fll=4}
local dtOnly=main:toggle('Defensive only with double tap',{default=false,flag='bld_dt'})
local cpitch=main:slider('Custom defensive pitch',-89,89,-89,{step=1,flag='bld_dp'})
local cyaw=main:slider('Custom defensive yaw',-180,180,135,{step=1,flag='bld_dy'})

local EL={}
for c=1,#AA_CONDS do
 EL[c]={}
 for _,f in ipairs(AA_FIELDS) do
  if not (c==1 and f.k=='ov') then
   local flag='b'..c..'_'..f.k
   local el
   local g=edit
   if f.t=='toggle' then el=g:toggle(f.label,{default=f.def,flag=flag})
   elseif f.t=='dd' then el=g:dropdown(f.label,f.opts,f.def,{flag=flag})
   else el=g:slider(f.label,f.min,f.max,f.def,{step=1,flag=flag}) end
   EL[c][f.k]=el
  end
 end
end

-- кнопка, а не on_change: иначе загрузка конфига затирала бы ваши правки пресетом
local function apply(i)
 local p=AA_PRESETS[i]
 if not p then return end
 for c=1,#AA_CONDS do
  for _,f in ipairs(AA_FIELDS) do
   local el=EL[c][f.k]
   if el then
    local v=f.def
    if p.shared[f.k]~=nil then v=p.shared[f.k] end
    if p[c] and p[c][f.k]~=nil then v=p[c][f.k] end
    if f.k=='ov' then v=p[c]~=nil end
    el:set(v)
   end
  end
 end
end
main:button('Apply preset',function()
 apply(preset:get())
 gui.notify('пресет применён: '..tostring(names[preset:get()]),{title='Drama',duration=2})
end)
apply(preset:get())

local hint=edit:label('Включите Override condition')
local shown={}
local function refresh()
 local cur=condEl:get()
 hint:set_visible(cur~=1 and not EL[cur].ov:get())
 for c=1,#AA_CONDS do
  local e=EL[c]
  local own=c==1 or e.ov:get()
  local mod,body,fl,dm=e.mod:get(),e.body:get(),e.fl:get(),e.dmode:get()
  for k,el in pairs(e) do
   local v=c==cur
   if v and k~='ov' then
    v=own and SECTIONS[k]==sectionEl:get()
    if k=='range' then v=v and mod~=1
    elseif k=='bside' then v=v and body==2
    elseif k=='bl' or k=='br' then v=v and body~=1
    elseif k=='fll' then v=v and fl~=1
    elseif k=='dpitch' or k=='dyaw' or k=='dfreq' or k=='dhold' then v=v and dm~=1 end
   end
   if shown[el]~=v then shown[el]=v;el:set_visible(v) end
  end
 end
end
refresh()
client.every(0.2,refresh)

local A={packet=nil,count=0,need=1,step=0,bcount=0,bneed=1,bside=1,dcount=0,dnext=6,dleft=0,
 dyawv=0,dpitchv=89,dflip=1,dspin=0,spin=0,fll=6,flTog=false,rside=1,ryaw=0,rpitch=1,seen=-10}

local function condition()
 local st=entity.get_local_state()
 local mv=st and st.move
 if not mv then return 2 end
 local v=mv.velocity
 local speed=v and math.sqrt(v.X*v.X+v.Z*v.Z) or 0
 local duck=(mv.duckAmount or 0)>0.5
 if mv.onGround==false then return duck and 8 or 7 end
 if duck then return speed>5 and 6 or 5 end
 if speed>110 then return 3 end
 if speed>5 then return 4 end
 return 2
end

local P={}
local function params()
 local c=condition()
 if c~=1 and not EL[c].ov:get() then c=1 end
 for k,el in pairs(EL[c]) do P[k]=el:get() end
 return P
end

function H.builder_on() return use:get() end

function H.builder_aa(cmd,base,abStage,exploitsOn)
 local now=globals.realtime()
 local p=params()
 if CACHE.any_vis then A.seen=now end
 if cmd.packet~=A.packet then
  A.packet=cmd.packet
  A.count=A.count+1
  if A.count>=A.need then
   A.count=0;A.step=A.step+1
   A.need=p.delay+(p.rdelay and math.random(0,p.delay) or 0)
   A.rside=math.random()<0.5 and 1 or -1
   A.ryaw=(math.random()*2-1)*p.range/2
   A.rpitch=math.random(1,3)
  end
  A.bcount=A.bcount+1
  if A.bcount>=A.bneed then
   A.bcount=0;A.bside=-A.bside
   A.bneed=p.delay+(p.rdelay and math.random(0,p.delay+1) or 0)
  end
  A.spin=(A.spin+p.range)%360
  local useDef=p.dmode==2 or (p.dmode==3 and now-A.seen<0.6)
  if useDef and dtOnly:get() then
   local ex=exploits.get_status()
   useDef=ex~=nil and ex.double_tap~=nil
  end
  if A.dleft>0 then A.dleft=A.dleft-1 end
  if not useDef then A.dleft=0
  elseif A.dleft==0 then
   A.dcount=A.dcount+1
   if A.dcount>=A.dnext then
    A.dcount=0
    A.dnext=math.max(2,p.dfreq+math.random(-1,1))
    A.dleft=p.dhold
    A.dflip=-A.dflip
    local dy,dp=p.dyaw,p.dpitch
    if dy==2 then A.dyawv=math.random()<0.5 and 90 or -90
    elseif dy==3 then A.dyawv=math.random(-180,180)
    elseif dy==5 then A.dyawv=180
    elseif dy==6 then A.dyawv=cyaw:get() end
    if dp==2 then A.dpitchv=-89 elseif dp==3 then A.dpitchv=0
    elseif dp==4 then A.dpitchv=89*A.dflip
    elseif dp==5 then A.dpitchv=math.random(-89,89)
    elseif dp==6 then A.dpitchv=cpitch:get() end
   end
  end
  if A.dleft>0 and p.dyaw==4 then A.dspin=(A.dspin+70)%360 end
  if p.fl==3 then A.flTog=not A.flTog;A.fll=A.flTog and p.fll or 1
  elseif p.fl==4 then A.fll=math.random(1,math.max(1,p.fll))
  else A.fll=p.fll end
 end

 local phase=A.step%2==0 and 1 or -1
 local def=A.dleft>0 and p.dmode>1
 local side=1
 if p.body==2 then side=p.bside==1 and 1 or -1
 elseif p.body==3 then side=p.rdelay and A.bside or phase
 elseif p.body==4 then side=A.rside end
 if CFG.aa_inv then side=-side end
 if H.rs_on:get() and ST.rnd_side==-1 then side=-side end
 if abStage>0 then side=-side end
 local amount=p.body==1 and 0 or (side==1 and p.bl or p.br)

 local view=cmd.view_yaw or 0
 local yaw
 if p.base==1 then yaw=base elseif p.base==2 then yaw=view+180 else yaw=view end
 yaw=yaw+(side==1 and p.yl or p.yr)
 local r=p.range
 if p.mod==2 then yaw=yaw+phase*r/2
 elseif p.mod==3 then yaw=yaw+(phase==1 and 0 or r)
 elseif p.mod==4 then yaw=yaw+A.ryaw
 elseif p.mod==5 then yaw=yaw+(A.step%3-1)*r/2
 elseif p.mod==6 then yaw=yaw+(A.step%5-2)*r/4
 elseif p.mod==7 then yaw=yaw+A.spin end
 if def then
  if p.dyaw==4 then yaw=yaw+A.dspin elseif p.dyaw>1 then yaw=yaw+A.dyawv end
 end
 -- фристендинг и мануалы основы важнее конструктора
 if ST.fs~=0 and CFG.aa_fs_yaw then yaw=ST.fs_base-ST.fs*90;side=ST.fs;amount=58;def=false end
 if ST.manual==1 then yaw=view+90 elseif ST.manual==2 then yaw=view-90 elseif ST.manual==3 then yaw=view+180 end

 local pitch=cmd.view_pitch or 0
 local pm=p.pitch
 if pm==2 then pitch=89 elseif pm==3 then pitch=-89 elseif pm==4 then pitch=0
 elseif pm==5 then pitch=89*phase elseif pm==6 then pitch=(A.rpitch==1 and 89) or (A.rpitch==2 and -89) or 0 end
 if def and p.dpitch>1 then pitch=A.dpitchv end

 cmd.yaw=utils.normalize_yaw(yaw)
 if pm>1 or (def and p.dpitch>1) then cmd.pitch=pitch end
 cmd.desync_amount=utils.clamp(amount,0,58)
 cmd.desync_side=side
 if p.fl>1 and not exploitsOn then
  local send=(cmd.chokedcommands or 0)>=A.fll
  cmd.send_packet=send;cmd.choke=not send
 end
 ST.side=side
 ST.aa.d=(cmd.real_foot and cmd.public_foot) and math.abs(utils.angle_diff(cmd.real_foot,cmd.public_foot)) or 0
 ST.aa.c=cmd.chokedcommands or 0
 ST.aa.fs=ST.fs;ST.aa.ab=ST.ab_cnt;ST.aa.amt=cmd.desync_amount
end
end

-- ================= TARGET HUD (по мотивам PRIMORDIAL) =================
do
local name,dmg,hc,at='',0,0,-10
client.set_event_callback('aim_fire',function(e)
 name=entity.get_name(e.target) or 'Unknown'
 dmg,hc,at=e.damage or 0,e.hitchance or 0,globals.realtime()
end)
client.set_event_callback('round_start',function() at=-10 end)
local HDR={font='ui_bold',size=11,color={205,200,215,255}}
local NAME={font='code',size=13,color={245,243,248,255}}
local SUB={font='code',size=11,color={165,160,174,255}}
client.set_event_callback('paint',function()
 if ST.standby or not UI.th_on:get() then return end
 local fresh=globals.realtime()-at<3
 if not fresh and not ui.is_menu_open() and not win:is_open() then return end
 local sw,sh=client.screen_size()
 local w,h=ST.th_w,ST.th_h
 local x=math.floor((sw-w)*UI.th_x:get()/1000)
 local y=math.floor((sh-h)*UI.th_y:get()/1000)
 renderer.rounded_rectangle(x,y,w,h,17,17,22,220,6)
 local drag_hi=(ST.drag=='th')
 renderer.rectangle(x,y,w,2,drag_hi and CFG.ar or 38,drag_hi and CFG.ag or 38,drag_hi and CFG.ab or 44,255)
 renderer.text_ex(x+10,y+6,'TARGET HUD',HDR)
 renderer.text_ex(x+10,y+29,fresh and name or 'Waiting...',NAME)
 renderer.text_ex(x+10,y+53,string.format('DMG: %d',fresh and dmg or 0),SUB)
 renderer.text_ex(x+112,y+53,string.format('HC: %d%%',fresh and hc or 0),SUB)
end)
end

function H.claim_lock()
 pcall(makefolder, C.dir)
 ST.locked = pcall(writefile, C.lock, ST.id)
 if not ST.locked then ST.err = 'lock unavailable' end
end
function H.check_lock()
 if ST.standby or not ST.locked then return end
 local ok, exists = pcall(isfile, C.lock)
 if ok and exists then
  local ok2, cur = pcall(readfile, C.lock)
  if ok2 and type(cur) == 'string' and #cur > 4 and cur ~= ST.id then
   ST.standby = true
   pcall(function() win:set_open(false) end)
   pcall(function() con_win:set_open(false) end)
   for k in pairs(ST.owned) do H.release(k) end
   pcall(client.set_smoke_hidden, false)
   pcall(client.reset_sky)
  end
 end
end
function H.sync_all_cfg()
 for key, ctrl in pairs(UI.bound) do CFG[key] = ctrl:get() end
 H.upd_vm()
 CFG.snd_hit = tostring(UI.snd_hit:get() or ''); CFG.snd_hs = tostring(UI.snd_hs:get() or '')
 CFG.snd_kill = tostring(UI.snd_kl:get() or '')
 local wi = UI.wm_i:get()
 if type(wi) == 'table' then CFG.wm_i = wi end
 CFG.t_en = UI.t_en:get(); CFG.t_txt = tostring(UI.t_txt:get() or 'but worked?'); CFG.t_st = UI.t_st:get()
 CFG.ar, CFG.ag, CFG.ab = H.col(UI.v_acc, 255)
 ST.theme_dirty = true
 CFG.tr, CFG.tg, CFG.tb, CFG.ta = H.col(UI.v_trc)
 pcall(function() UI.js_key:set_visible(CFG.js_mode == 1) end)
 ST.prev_ml, ST.prev_mr, ST.prev_mb = UI.aa_ml:get(), UI.aa_mr:get(), UI.aa_mb:get()
 ST.manual = 0
 H.sync_fov_keys()
end
function H.apply_sky()
 if ST.standby or not client.set_sky then return end
 local sky = not H.opt.world:get() and C.skies[UI.v_sky:get()]
 if sky then pcall(client.set_sky, sky) else pcall(client.reset_sky) end
end
function H.apply_theme()
 ST.theme_dirty = false
 local key = CFG.ar .. ',' .. CFG.ag .. ',' .. CFG.ab .. ',' .. (H.menu_scale or 1)
 if key == (ST.theme_key or '168,15,34,1') then return end
 ST.theme_key = key
 local t = H.make_theme({CFG.ar, CFG.ag, CFG.ab})
 pcall(function() win:set_theme(t) end)
 pcall(function() con_win:set_theme(t) end)
end
function H.mark_vis_dirty()
 ST.visual_job = nil
 ST.vis_dirty = true
 ST.vis_at = globals.realtime() + 0.25
end
do
 local function bind_cfg(ctrl, key, extra)
  UI.bound[key] = ctrl
  ctrl:on_change(function(v) if ST.standby then return end; CFG[key] = v; if extra then extra(v) end end)
 end
 bind_cfg(UI.rg_en, 'rg_en', function(v) ST.lexp = ''; H.apply_exp(CACHE.wc); if not v then ST.in_cd = false; ST.wb_mode, ST.clutch = false, false end end); bind_cfg(UI.rg_s1t, 'rg_s1t'); bind_cfg(UI.rg_hp, 'rg_hp')
 bind_cfg(UI.rg_wb, 'rg_wb')
 bind_cfg(UI.rg_hs, 'rg_hs', function() ST.lexp = ''; H.apply_exp(CACHE.wc) end)
 bind_cfg(UI.rg_dt, 'rg_dt', function() ST.lexp = ''; H.apply_exp(CACHE.wc) end)
 bind_cfg(UI.rg_thr, 'rg_thr')
 bind_cfg(UI.rg_sg, 'rg_sg'); bind_cfg(UI.rg_vt, 'rg_vt')
 bind_cfg(UI.rg_bp, 'rg_bp'); bind_cfg(UI.rg_cl, 'rg_cl'); bind_cfg(UI.rg_mdv, 'rg_mdv')
 bind_cfg(UI.rg_lb, 'rg_lb'); bind_cfg(UI.rg_os, 'rg_os')
 bind_cfg(UI.js_en, 'js_en')
 bind_cfg(UI.js_mode, 'js_mode', function(v) pcall(function() UI.js_key:set_visible(v == 1) end) end)
 bind_cfg(UI.js_hc, 'js_hc')
 bind_cfg(UI.res_en, 'res_en'); bind_cfg(UI.res_cv, 'res_cv')
 bind_cfg(UI.aa_en, 'aa_en'); bind_cfg(UI.aa_ps, 'aa_ps'); bind_cfg(UI.aa_fs, 'aa_fs')
 bind_cfg(UI.aa_fs_yaw, 'aa_fs_yaw'); bind_cfg(UI.aa_dg, 'aa_dg'); bind_cfg(UI.aa_pj, 'aa_pj')
 bind_cfg(UI.aa_fl, 'aa_fl'); bind_cfg(UI.aa_fll, 'aa_fll'); bind_cfg(UI.aa_def, 'aa_def')
 bind_cfg(UI.ab_en, 'ab_en'); bind_cfg(UI.aa_bs, 'aa_bs'); bind_cfg(UI.aa_use, 'aa_use')
 bind_cfg(UI.aa_jit_duck, 'aa_jit_duck')
 bind_cfg(UI.aa_jit_st, 'aa_jit_st'); bind_cfg(UI.aa_jit_mv, 'aa_jit_mv'); bind_cfg(UI.aa_jit_air, 'aa_jit_air')
 bind_cfg(UI.mv_bh, 'mv_bh', function(v) if ST.k_bh then H.setting(ST.k_bh, v) end end)
 bind_cfg(UI.mv_as, 'mv_as', function(v)
  if ST.k_as then H.setting(ST.k_as, v) end
  if ST.k_ast then H.strafe_type(ST.k_ast, ST.info[ST.k_ast]) end
 end)
 bind_cfg(UI.qp_en, 'qp_en', function(v) if not v then ST.qp_org = nil; ST.qp_ret = false end end)
 bind_cfg(UI.mv_ps, 'mv_ps')
 local function camera_dirty() ST.cam_dirty = true end
 bind_cfg(UI.c_fake, 'tp_fake', function() ST.fake_dirty = true end)
 bind_cfg(UI.c_native, 'tp_native', camera_dirty)
 bind_cfg(UI.c_tp, 'tp_en', camera_dirty); bind_cfg(UI.c_m3, 'tp_m3'); bind_cfg(UI.c_sm, 'tp_sm')
 bind_cfg(UI.c_dst, 'tp_dst', camera_dirty); bind_cfg(UI.c_col, 'tp_col')
 local function dirty_fov() ST.fov_dirty = true end
 bind_cfg(UI.c_fov, 'fov', dirty_fov)
 bind_cfg(UI.vm_fov, 'vm_fov', dirty_fov)
 bind_cfg(UI.vm_x, 'vm_x', H.upd_vm); bind_cfg(UI.vm_y, 'vm_y', H.upd_vm); bind_cfg(UI.vm_z, 'vm_z', H.upd_vm)
 bind_cfg(UI.v_night, 'v_night', H.mark_vis_dirty)
 bind_cfg(UI.v_ev, 'v_ev', H.mark_vis_dirty)
 bind_cfg(UI.v_sky, 'v_sky', H.apply_sky)
 bind_cfg(UI.v_glow, 'v_glow', H.mark_vis_dirty)
 bind_cfg(UI.v_smk, 'v_smk')
 bind_cfg(UI.v_tr, 'v_tr'); bind_cfg(UI.v_wf, 'v_wf')
 bind_cfg(UI.v_hm, 'v_hm', H.mark_vis_dirty)
 bind_cfg(UI.v_osa, 'v_osa'); bind_cfg(UI.v_nade, 'v_nade')
 bind_cfg(UI.v_dmg, 'v_dmg', H.mark_vis_dirty)
 bind_cfg(UI.v_bomb, 'v_bomb'); bind_cfg(UI.v_dim, 'v_dim'); bind_cfg(UI.v_snow, 'v_snow')
 bind_cfg(UI.v_snd, 'v_snd', H.mark_vis_dirty); bind_cfg(UI.v_vol, 'v_vol')
 UI.snd_hit:on_change(function(v) CFG.snd_hit = tostring(v or '') end)
 UI.snd_hs:on_change(function(v) CFG.snd_hs = tostring(v or '') end)
 UI.snd_kl:on_change(function(v) CFG.snd_kill = tostring(v or '') end)
 UI.snd_pre:on_change(function(idx)
  local p = C.snd_presets[idx]
  if p then
   CFG.snd_hit, CFG.snd_hs, CFG.snd_kill = p.hit, p.hs, p.kill
   pcall(function() UI.snd_hit:set(p.hit); UI.snd_hs:set(p.hs); UI.snd_kl:set(p.kill) end)
  end
 end)
 bind_cfg(UI.v_ind, 'v_ind'); bind_cfg(UI.v_arr, 'v_arr'); bind_cfg(UI.v_log, 'v_log')
 bind_cfg(UI.kb_en, 'kb_en'); bind_cfg(UI.wm_en, 'wm_en')
 UI.wm_i:on_change(function(v) if type(v) == 'table' then CFG.wm_i = v end end)
 UI.v_acc:on_change(function() CFG.ar, CFG.ag, CFG.ab = H.col(UI.v_acc, 255); ST.theme_dirty = true; H.mark_vis_dirty() end)
 UI.v_trc:on_change(function() CFG.tr, CFG.tg, CFG.tb, CFG.ta = H.col(UI.v_trc) end)
 UI.v_cvis:on_change(H.mark_vis_dirty); UI.v_cxqz:on_change(H.mark_vis_dirty)
 UI.v_cgl:on_change(H.mark_vis_dirty); UI.v_chnd:on_change(H.mark_vis_dirty)
 UI.t_txt:on_change(function(v) CFG.t_txt = tostring(v or 'but worked?') end)
 UI.t_st:on_change(function(v) CFG.t_st = v end)
 UI.t_en:on_change(function(v)
  CFG.t_en = v
  if v then H.scan_tag(true)
  else H.lbl(UI.t_stat, 'off'); H.release(ST.k_tg_b); H.release(ST.k_tg_c); H.release(ST.k_tg_t); ST.ltag = '' end
 end)
end
function H.export_field(field, value, auto)
 if auto == 'auto' then
  local q = ST.export_queue
  q[#q + 1] = {field, value}
  return
 end
 field:set_visible(value ~= '')
 field:set(value)
end
function H.history(rows, labels, fields, count, empty, export)
 for i = 1, count do
  local row = rows[#rows - i + 1]
  local show = row ~= nil or i == 1
  if show then
   local text = empty
   if row then
    local detail = row
    if rows == TEL.dlog then
     detail = row:gsub(' | ', '\n    ', 1):gsub(' | (d[^|]+) | ', ' | %1\n    ', 1)
    else
     detail = row:gsub(' s(%d)', '\n    s%1', 1)
    end
    text = string.format('%02d  %s', i, detail)
   end
   H.lbl(labels[i], text)
  end
  if CON.visible[labels[i]] ~= show then
   labels[i]:set_visible(show)
   CON.visible[labels[i]] = show
  end
  if export then
   local flat_row = row and string.gsub(string.gsub(row, '[\r\n]+', ' / '), '%s%s+', ' ') or ''
   H.export_field(fields[i], H.clip(flat_row, 250), export)
  end
 end
end
function H.scan_keys()
 if ST.standby then return end
 for pref, rows in pairs(CON.keys) do
  local ok, keys = pcall(ui.list_settings, pref)
  local names = {}
  if ok and type(keys) == 'table' then
   for _, key in ipairs(keys) do
    local info_ok, info = H.setting_info(key)
    if info_ok and info and info.type ~= 'text' then names[#names + 1] = string.sub(key, #pref + 1) end
   end
  end
  table.sort(names)
  local text = #names > 0 and table.concat(names, ' ') or 'no settings found'
  for i, row in ipairs(rows) do
   local part = H.clip(text, 250)
   row:set_visible(#part > 0)
   row:set(i == #rows and #text > 250 and (part .. ' ...') or part)
   text = string.sub(text, #part + 1)
  end
 end
end
function H.refresh_con(do_keys)
 local dur = math.max(1, globals.realtime() - TEL.t0)
 local af = (TEL.fs > 0) and (TEL.fn / TEL.fs) or 0
 local ap = (TEL.pn > 0) and (TEL.ps / TEL.pn) or 0
 local hr = (TEL.sh > 0) and (TEL.h / TEL.sh * 100) or 0
 local ex = (exploits and exploits.get_status and exploits.get_status()) or {}
 local es = ex.double_tap and ('dt:' .. tostring(ex.double_tap)) or (ex.hide_shots and 'hs:on' or 'exp:off')
 local s1 = string.format('k/d %d/%d | rnd %d | %.0fs | dmg %d', TEL.k, TEL.d, TEL.rnd, dur, TEL.dmg)
 local s2 = string.format('fps %.0f(min%.0f) | ping %.0f(max%.0f) | %s', af, (TEL.fmin < 999 and TEL.fmin or 0), ap, TEL.pmax, es)
 local s3 = string.format('hits %d/%d  %.0f%%  |  miss %d  |  other %d\naim fire %d  |  shot replies %d\nmatched by cmd %d  |  veto %d  |  pstop %d  |  qp %d', TEL.h, TEL.sh, hr, TEL.m, TEL.sh - TEL.h - TEL.m, TEL.af, TEL.replies, TEL.matched, TEL.vt, TEL.pst, TEL.qpn)
 local mr = {}
 for k, v in pairs(TEL.mr) do table.insert(mr, k .. '=' .. v) end
 table.sort(mr)
 local s4 = 'miss: ' .. (#mr > 0 and table.concat(mr, ', ') or 'none')
 local s5 = (TEL.sp_n > 0) and string.format('spread(%d): spd=%.0f hc=%.0f chk=%.1f dst=%.0f bt=%d',
  TEL.sp_n, TEL.sp_s / TEL.sp_n, TEL.sp_h / TEL.sp_n, TEL.sp_c / TEL.sp_n, TEL.sp_d / TEL.sp_n, TEL.sp_b) or 'spread(0): clean'
 local s6 = (TEL.ht_n > 0) and string.format('hits(%d): spd=%.0f hc=%.0f chk=%.1f dst=%.0f',
  TEL.ht_n, TEL.ht_s / TEL.ht_n, TEL.ht_h / TEL.ht_n, TEL.ht_c / TEL.ht_n, TEL.ht_d / TEL.ht_n) or 'hits(0): none'
 local bs = {}
 for k, v in pairs(ST.hc_b) do if v > 0 then table.insert(bs, k .. '=+' .. v .. '%') end end
 local s7 = 'guard: ' .. (#bs > 0 and table.concat(bs, ' ') or '0%')
 local ws, weapon_rows = {}, {}
 for w, d in pairs(TEL.wep) do
  ws[#ws + 1] = string.format('%s(%d/%d sp:%d k:%d)', w, d.h, d.sh, d.sp, d.k)
  local pct = d.sh > 0 and string.format('%.0f%%', 100 * d.h / d.sh) or 'n/a'
  weapon_rows[#weapon_rows + 1] = string.format('%-13s %3d/%-3d %4s  k%-2d  sp%d', string.lower(w), d.h, d.sh, pct, d.k, d.sp)
 end
 table.sort(weapon_rows)
 table.sort(ws)
 local s8 = 'weapons: ' .. (#ws > 0 and table.concat(ws, ' | ') or 'none')
 local rs = {}
 for m, d in pairs(TEL.racc) do table.insert(rs, string.format('%s(%d/%d)', m, d.h, d.m)) end
 table.sort(rs)
 local s9 = 'resolver h/m: ' .. (#rs > 0 and table.concat(rs, ' ') or 'none')
 s9 = s9 .. string.format('\nhead hit %d/%d | aimed %d/%d', TEL.hg.head or 0, TEL.h, TEL.head_aim, TEL.aimed)
 local stl = {}
 for k, v in pairs(TEL.rstat) do table.insert(stl, {k = k, v = v}) end
 table.sort(stl, function(a, b) return a.v > b.v end)
 local st1 = {}
 for i = 1, math.min(4, #stl) do table.insert(st1, stl[i].k .. '=' .. stl[i].v) end
 local s10 = 'rage samples: ' .. (#st1 > 0 and table.concat(st1, ' | ') or 'none')
 local s11 = string.format('aa: d%.0f c%d fs%d ab%d amt%d', ST.aa.d, ST.aa.c, ST.aa.fs, ST.aa.ab, ST.aa.amt)
 s11 = s11 .. ' | fl cap ' .. (CFG.aa_fl and tostring(ST.lag_value or 'lua') or 'off')
 local cam = string.format('cam %s | gaps %d/%d | near %d | key %d', CFG.tp_en and CFG.tp_on and '3p' or '1p', TEL.cam_gaps, TEL.cam_frames, TEL.short, TEL.swaps)
 cam = cam .. string.format('\nbase %s | menu gaps %d', ST.cam_native and '3p' or (CFG.tp_en and CFG.tp_on and 'lua' or '1p'), TEL.gaps_menu)
 if TEL.native_in > 0 then cam = cam .. string.format(' | in %d/%d', TEL.native_on, TEL.native_in) end
 local function opt(k)
  if ST.pending_settings[k] ~= nil then return 'wait' end
  if not ST.owned[k] then return 'n/a' end
  return ST.desired[k] and 'on' or 'off'
 end
 cam = cam .. '\nlag  cam ' .. opt('Visuals.CameraMode.cameraLag') .. '  body ' .. opt('Visuals.CameraMode.playerLag') .. '  fake ' .. opt('Visuals.Other.localFake')
 local cost = string.format('peak  draw %d  pose %d  line %d\nui gaps %d', TEL.draw_max, TEL.pose_max, TEL.line_max, TEL.ui_lost)
 local limits = string.format('bt skipped %d | learn deferred %d', TEL.bt_drop, TEL.deferred)
 local scans = string.format('view %d | scan %d | last bt %d', TEL.views, TEL.scans, TEL.limited)
 scans = scans .. string.format('\nprobe %d/%d | edge %d', TEL.positive, TEL.probes, TEL.edges)
 scans = scans .. string.format('\ncached %d | pruned %d | peak %.1fms', TEL.saved, TEL.pruned, ST.scan_peak * 1000)
 scans = scans .. string.format('\nvs killer 1.5s  no fire %d | fired %d', TEL.early, TEL.reply)
 local rl = rage.get_last() or {}
 local last = 'last  ' .. string.lower(tostring(rl.status or TEL.latest)) .. '\n' .. scans
 H.lbl(CON.cam, cam); H.lbl(CON.cost, cost); H.lbl(CON.limits, limits); H.lbl(CON.last, last)
 local fx = #ST.k_hm == 0 and 'hit fx  open visuals to rescan' or ('native hit fx  ' .. #ST.k_hm .. ' disabled')
 fx = fx .. string.format('\nbhop %s | strafe %s | resync %d', CFG.mv_bh and (ST.owned[ST.k_bh] and 'on' or 'local') or 'off', CFG.mv_as and (ST.owned[ST.k_ast] and 'set' or 'missing') or 'off', TEL.repairs)
 H.lbl(CON.init, ST.err == 'ok' and fx or ST.err)
 H.lbl(CON.kd, s1); H.lbl(CON.perf, s2); H.lbl(CON.comb, s3)
 H.lbl(CON.miss, s4); H.lbl(CON.sp, s5); H.lbl(CON.ht, s6)
 H.lbl(CON.sg, s7); H.lbl(CON.wep, #weapon_rows == 0 and 'no shots' or table.concat(weapon_rows, '\n')); H.lbl(CON.res, s9)
 H.lbl(CON.rst, #st1 == 0 and 'no samples' or string.lower((table.concat(st1, '\n'):gsub('=', '  ')))); H.lbl(CON.aa, s11)
 if do_keys then ST.export_queue = do_keys == 'auto' and {} or nil end
 H.history(TEL.dlog, CON.d, CON.ed, 5, 'no deaths', do_keys)
 H.history(TEL.slog, CON.s, CON.es, 7, 'no shots', do_keys)
 if do_keys then
  local full = table.concat({s1, s2, s3, cam, cost, limits, fx, last, s4, s5, s6, s7, s8, s9, s10, s11, ST.err}, ' | ')
  full = string.gsub(string.gsub(full, '[\r\n]+', ' / '), '%s%s+', ' ')
  for _, field in ipairs(CON.report) do
   local part = H.clip(full, 248)
   H.export_field(field, part, do_keys)
   full = string.sub(full, #part + 1)
  end
 end
end
function H.scan_tag(force)
 local ok, keys = pcall(ui.list_settings, 'Misc.')
 if ST.standby or not ok or type(keys) ~= 'table' then return false end
 for _, k in ipairs(keys) do
  local kl = string.lower(tostring(k))
  local ok2, info = pcall(ui.get_setting_info, k)
  if ok2 and type(info) == 'table' then
   local t = info.type
   if string.find(kl, 'clan', 1, true) or string.find(kl, 'tag', 1, true) then
    if t == 'checkbox' then ST.k_tg_b = k
    elseif t == 'combo' then ST.k_tg_c = k
    elseif t == 'text' then ST.k_tg_t = k end
   end
  end
 end
 if not CFG.t_en then H.lbl(UI.t_stat, 'off'); return false end
 if force then
  if ST.k_tg_b then H.setting(ST.k_tg_b, true) end
  if ST.k_tg_c then
   local ok2, info = pcall(ui.get_setting_info, ST.k_tg_c)
   if ok2 and info then H.combo(ST.k_tg_c, info, {'custom'}) end
  end
 end
 if ST.k_tg_t then H.lbl(UI.t_stat, 'synced: ' .. ST.k_tg_t); return true end
 H.lbl(UI.t_stat, 'open misc tab once')
 return false
end
C.pose_opts = {
 ['Visuals.CameraMode.cameraLag'] = false,
 ['Visuals.CameraMode.playerLag'] = false,
 ['Visuals.CameraMode.smoothFirst'] = false,
 ['Visuals.Chams.localOpacity'] = 100,
 ['Visuals.Other.predictedLocalPose'] = true,
 ['Visuals.Other.localFake'] = true,
 ['Visuals.Other.localFakeColor'] = {8, 8, 10, 160}
}
function H.sync_pose(retry)
 local pending = false
 for k, v in pairs(C.pose_opts) do
  if not retry or not ST.owned[k] then
   local ok, info = H.setting_info(k)
   if k == 'Visuals.Other.localFake' then v = CFG.tp_fake end
   if not ok or not info or not H.setting(k, v) then pending = true end
  end
 end
 ST.pose_pending = pending
end
function H.sync_camera()
 if ST.standby then return end
 ST.cam_dirty = false
 local on = CFG.tp_native and CFG.tp_en and CFG.tp_on
 local key, hot, dist = ST.k_tp_b, ST.k_tp_key, ST.k_tp_dist
 ST.cam_native = false
 if not key then return end
 if not on then
  H.setting(key, false)
  H.release(hot)
  H.release(dist)
  return
 end
 if dist then
  local info = ST.info[dist]
  if info then H.setting(dist, utils.clamp(CFG.tp_dst, info.min or 0, info.max or 240)) end
 end
 if not H.setting(key, true) then return end
 ST.cam_native = not hot or H.setting(hot, {Key = 'None', Mode = 'Always'})
 if ST.pose_pending then ST.move_check_at = globals.realtime() + 0.3 end
end
function H.native_fx(k, kl, info)
 local t = info.type
 local key = string.gsub(kl, '%.', '')
 if string.find(key, 'clantag', 1, true) then return true end
 if C.pose_opts[k] ~= nil or key:find('^visualslocalplayer') then return true end
 if string.find(key, 'thirdperson', 1, true) then
  local suffix = string.match(key, '^visuals[a-z]*thirdperson(.*)$')
  if suffix and not string.find(key, 'spec', 1, true) then
   if t == 'checkbox' and (suffix == '' or suffix == 'enabled' or suffix == 'enable') then
    ST.k_tp_b = k
   elseif t == 'hotkey' and (suffix == '' or suffix == 'key' or suffix == 'bind' or suffix == 'hotkey') then
    ST.k_tp_key = k
   elseif t == 'slider' and (suffix == 'distance' or suffix == 'dist') then
    ST.k_tp_dist = k
   end
  end
  return true
 end
 if t == 'slider' and string.find(key, 'fov', 1, true) and not string.find(key, 'scope', 1, true)
  and not string.find(key, 'aim', 1, true) and not string.find(key, 'zoom', 1, true) then
  local vm = string.find(key, 'viewmodel', 1, true) or string.find(key, 'vmfov', 1, true) or string.find(key, 'weaponfov', 1, true)
  local mn, mx = info.min or 50, info.max or 140
  if mx >= 70 then
   ST.k_vfov[#ST.k_vfov + 1] = {k = k, mn = mn, mx = mx, vm = vm}
   H.setting(k, utils.clamp(vm and CFG.vm_fov or CFG.fov, mn, mx))
  end
  return true
 end
 if k == 'Visuals.Other.hitMarkerSound' or string.find(key, 'hitsound', 1, true) or string.find(key, 'killsound', 1, true) then
  if not CFG.v_snd then H.release(k)
  elseif t == 'checkbox' then H.setting(k, false)
  elseif t == 'combo' then H.combo(k, info, {'off', 'none'}) end
  return true
 end
 if not (k == 'Visuals.DamageLog.enabled' or string.find(key, 'hitmark', 1, true) or string.find(key, 'hitdamage', 1, true)
  or string.find(key, 'damageindicator', 1, true) or string.find(key, 'damagenumber', 1, true)
  or string.find(key, 'floatingdamage', 1, true) or string.find(key, 'damagemark', 1, true)
  or string.find(key, 'damagetext', 1, true) or string.find(key, 'hitindicator', 1, true)) then return false end
 local ok = false
 if t == 'checkbox' then ok = H.setting(k, false)
 elseif t == 'combo' then ok = H.combo(k, info, {'off', 'none', 'disable'})
 elseif t == 'multiselect' and info.options then
  local flags = {}
  for i = 1, #info.options do flags[i] = false end
  ok = H.setting(k, flags)
 end
 if ok then
  local hits = ST.visual_job and ST.visual_job.hits or ST.k_hm
  hits[#hits + 1] = k
 end
 return true
end
function H.world_value(key, info)
 local night = UI.v_night:get() and not H.opt.world:get()
 if info.type == 'slider' then
  if night and key:find('exposure', 1, true) then return utils.clamp(UI.v_ev:get() / 10, info.min or -3, info.max or 3) end
  return nil
 end
 if info.type ~= 'checkbox' then return nil end
 if H.opt.world:get() and key:find('night', 1, true) then return false end
 if H.opt.chams:get() and (key:find('chams', 1, true) or key:find('glow', 1, true)) then return false end
 if H.opt.weather:get() then
  for _, word in ipairs({'fog', 'storm', 'rain', 'snow', 'lightning', 'dof', 'blur'}) do
   if key:find(word, 1, true) then return false end
  end
 end
 if key:find('bloom', 1, true) then
  if H.opt.bloom:get() then return false end
  if UI.v_bloom:get() then return true end
  return nil
 end
 if night and (key:find('night', 1, true) or key == 'visuals.world.enabled' or key == 'visuals.world.exposureenabled') then return true end
 return nil
end

function H.apply_visuals()
 if ST.standby then return end
 for _, prefix in ipairs({'World.', 'Visuals.'}) do
  local ok, keys = pcall(ui.list_settings, prefix)
  for _, name in ipairs(ok and keys or {}) do
   local found, info = H.setting_info(name)
   if found and type(info) == 'table' then
    local value = H.world_value(string.lower(name), info)
    if value == nil then
     H.release(name)
    elseif pcall(ui.set_setting, name, value) then
     ST.owned[name] = true
    end
   end
  end
 end
end
function H.strafe_type(k, info)
 if not info then
  local ok, result = H.setting_info(k)
  if not ok or not result then return end
  info = result
 end
 if not CFG.mv_as then
  if not H.combo(k, info, {'disabled', 'off', 'none'}) then H.release(k) end
 elseif not H.combo(k, info, {'wasd', 'direct', 'multi', 'movement', 'rage'}) and info.options and #info.options >= 2 then
  H.setting(k, 2)
 end
end
function H.sanitize_base()
 local set_it = H.setting
 local hold_off = {Key = 'None', Mode = 'Hold'}
 local alw_on = {Key = 'None', Mode = 'Always'}
 local stop_std = {true, false, false}
 local stop_dgl = {true, false, true}
 for _, g in ipairs(C.rg_groups) do
  local p = 'Rage.' .. g
  ST.enabled_keys[p .. 'enabled'] = 'rg_en'
  set_it(p .. 'enabled', CFG.rg_en)
  set_it(p .. 'key', alw_on)
  set_it(p .. 'autoStop', true)
  set_it(p .. 'autoStopKey', alw_on)
  set_it(p .. 'autoStopOptions', g == 'deagle.' and stop_dgl or stop_std)
  set_it(p .. 'preferBody', g == 'awp.')
  set_it(p .. 'preferSafe', false)
  set_it(p .. 'damageOverride', false)
  set_it(p .. 'forceBodyKey', hold_off)
  set_it(p .. 'forceSafeKey', hold_off)
  set_it(p .. 'damageOverrideKey', hold_off)
  -- hitboxes/multipoint/hitchance/minDamage сюда больше не пишем: эти поля теперь
  -- {link=...} контролы на вкладке Guns, они сами являются этими настройками.
 end
 set_it('Rage.autoFire', true); set_it('Rage.autowall', true); set_it('Rage.silent', true)
 set_it('Rage.aaCorrection', true); set_it('Rage.resolverMode', 1); set_it('Rage.safeUnresolved', true)
 set_it('Rage.backtrack', 3); set_it('Rage.fov', 180)
 set_it('Rage.forceBody', false); set_it('Rage.forceSafe', false)
 set_it('Rage.bodyAim', 1); set_it('Rage.safePoint', 1)
 set_it('Rage.quickPeek', false); set_it('Rage.quickPeekKey', hold_off)
 set_it('Rage.fakeDuck', false); set_it('Rage.fakeDuckKey', hold_off)
 ST.enabled_keys['AA.enabled'] = 'aa_en'
 ST.enabled_keys['AA.fakeLag'] = 'aa_fl'
 set_it('AA.enabled', CFG.aa_en); set_it('AA.desync', true); set_it('AA.desyncAmount', 58)
 set_it('AA.pitch', 2); set_it('AA.yaw', 2); set_it('AA.yawBase', 2); set_it('AA.yawOffset', 180)
 set_it('AA.antiBrute', false); set_it('AA.freestandBody', false)
 set_it('AA.manualLeft', false); set_it('AA.manualRight', false); set_it('AA.manualBack', false)
 set_it('AA.manualLeftKey', hold_off); set_it('AA.manualRightKey', hold_off); set_it('AA.manualBackKey', hold_off)
 set_it('AA.inverter', false); set_it('AA.inverterKey', hold_off); set_it('AA.legit', false)
 set_it('AA.standing.override', false); set_it('AA.moving.override', false)
 set_it('AA.slowWalk.override', false); set_it('AA.air.override', false)
 set_it('AA.fakeLag', CFG.aa_en and CFG.aa_fl); set_it('AA.fakeLagKey', alw_on)
 set_it('AA.fakeLagAmount', 2); set_it('AA.fakeLagVariance', 0)
 ST.lag_key, ST.lag_min, ST.lag_max = 'AA.fakeLagLimit', 1, 15
 local lim = utils.clamp(H.lag_limit(globals.realtime()), 1, 15)
 if set_it('AA.fakeLagLimit', lim) then ST.lag_value = lim end
 set_it('Visuals.World.stormFlashes', false); set_it('Visuals.World.showBolts', false)
 set_it('Visuals.World.lightning', false); set_it('Visuals.World.dof', false)
 set_it('Visuals.World.fullbright', false); set_it('Visuals.Screen.hidden', false)
 set_it('Visuals.Screen.vignette', false); set_it('Visuals.DamageLog.enabled', false)
 set_it('Visuals.Effects.damageMarkers', false)
 ST.k_bh, ST.k_as, ST.k_ast = 'Misc.bunnyHop', 'Misc.airStrafe', 'Misc.airStrafeType'
 set_it('Misc.bunnyHop', CFG.mv_bh); set_it('Misc.airStrafe', CFG.mv_as); set_it('Misc.airStrafeType', CFG.mv_as and 2 or 1)
 set_it('Misc.keybindList', false); set_it('Misc.overrideFov', utils.clamp(CFG.fov, 70, 140))
 set_it('Visuals.Effects.viewmodelFov', utils.clamp(CFG.vm_fov, 50, 130))
end
function H.game_key(pref, k)
 local set_it = H.setting
 local kl = string.gsub(string.lower(tostring(k)), '[%s_%-]', '')
 if string.find(kl, 'clantag', 1, true) then return end
 local ok2, info = H.setting_info(k)
 if ok2 and type(info) == 'table' then
  ST.game_known[k] = true
  local t = info.type
  if pref == 'Rage.' then
   if string.find(kl, 'doubletap', 1, true) then
    if t == 'checkbox' then table.insert(ST.k_dtb, k)
    elseif t == 'hotkey' then table.insert(ST.k_dtk, k) end
   elseif string.find(kl, 'hideshot', 1, true) or string.find(kl, 'onshot', 1, true) then
    if t == 'checkbox' then table.insert(ST.k_hsb, k)
    elseif t == 'hotkey' then table.insert(ST.k_hsk, k) end
   elseif t == 'checkbox' then
    if string.sub(kl, -7) == 'enabled' then
     ST.enabled_keys[k] = 'rg_en'
     set_it(k, CFG.rg_en)
    elseif string.find(kl, 'forcebody', 1, true) or string.find(kl, 'forcesafe', 1, true)
     or string.find(kl, 'prefersafe', 1, true) or string.find(kl, 'damageoverride', 1, true)
     or string.find(kl, 'fakeduck', 1, true) or string.find(kl, 'quickpeek', 1, true)
     or (string.find(kl, 'preferbody', 1, true) and not string.find(kl, 'awp', 1, true)) then
     set_it(k, false)
    elseif string.find(kl, 'autofire', 1, true) or string.find(kl, 'autopenetration', 1, true)
     or string.find(kl, 'autowall', 1, true) or string.find(kl, 'silent', 1, true)
     or string.find(kl, 'correction', 1, true) or string.find(kl, 'autoscope', 1, true)
     or string.find(kl, 'quickstop', 1, true) or string.find(kl, 'autostop', 1, true)
     or string.find(kl, 'safeunresolved', 1, true) or string.find(kl, 'recoil', 1, true) then
     set_it(k, true)
    end
   elseif t == 'hotkey' then
    if string.sub(kl, -4) == '.key' or string.find(kl, 'quickstop', 1, true) or string.find(kl, 'autostop', 1, true) then
     set_it(k, {Key = 'None', Mode = 'Always'})
    elseif string.find(kl, 'forcebody', 1, true) or string.find(kl, 'forcesafe', 1, true)
     or string.find(kl, 'damageoverride', 1, true) or string.find(kl, 'fakeduck', 1, true) then
     set_it(k, {Key = 'None', Mode = 'Hold'})
    end
   elseif t == 'multiselect' and string.find(kl, 'autostopoptions', 1, true) then
    set_it(k, string.find(kl, 'deagle', 1, true) and {true, false, true} or {true, false, false})
   elseif t == 'slider' and string.find(kl, 'fov', 1, true) then
    set_it(k, info.max or 180)
   elseif t == 'combo' then
    if string.find(kl, 'quickstop', 1, true) or string.find(kl, 'autostop', 1, true) then
     H.combo(k, info, {'always'})
    elseif string.find(kl, 'backtrack', 1, true) then
     if not H.combo(k, info, {'all', 'high', 'max'}) and info.options then set_it(k, #info.options) end
    elseif string.find(kl, 'bodyaim', 1, true) or string.find(kl, 'safepoint', 1, true) then
     set_it(k, 1)
    elseif string.find(kl, 'resolver', 1, true) or string.find(kl, 'correction', 1, true) then
     H.combo(k, info, {'default'})
    end
   end
  elseif pref == 'AA.' then
   local flat = string.gsub(kl, '%.', '')
   if string.find(kl, 'doubletap', 1, true) then
    if t == 'checkbox' then table.insert(ST.k_dtb, k)
    elseif t == 'hotkey' then table.insert(ST.k_dtk, k) end
   elseif string.find(kl, 'hideshot', 1, true) or string.find(kl, 'onshot', 1, true) then
    if t == 'checkbox' then table.insert(ST.k_hsb, k)
    elseif t == 'hotkey' then table.insert(ST.k_hsk, k) end
   elseif t == 'checkbox' then
    if kl == 'aa.enabled' or flat == 'aafakelag' or flat == 'aafakelagenabled' then
     ST.enabled_keys[k] = kl == 'aa.enabled' and 'aa_en' or 'aa_fl'
     set_it(k, CFG.aa_en and CFG[ST.enabled_keys[k]])
    elseif string.find(kl, 'antibrute', 1, true) or string.find(kl, 'freestandbody', 1, true)
     or string.find(kl, 'manual', 1, true) or string.find(kl, 'inverter', 1, true)
     or string.find(kl, 'override', 1, true) or kl == 'aa.legit' then
     set_it(k, false)
    elseif string.find(kl, 'enable', 1, true)
     or string.find(kl, 'bomb', 1, true) or string.find(kl, 'desync', 1, true) then
     set_it(k, true)
    end
   elseif t == 'hotkey' then
    if string.find(kl, 'manual', 1, true) or string.find(kl, 'inverter', 1, true) then
     set_it(k, {Key = 'None', Mode = 'Hold'})
    elseif string.find(kl, 'fakelag', 1, true) then
     set_it(k, {Key = 'None', Mode = 'Always'})
    end
   elseif t == 'combo' then
    if flat == 'aafakelagamount' then
     if not H.combo(k, info, {'maximum', 'max'}) then set_it(k, 2) end
    elseif string.find(kl, 'base', 1, true) then H.combo(k, info, {'target'})
    elseif string.find(kl, 'pitch', 1, true) then H.combo(k, info, {'down'}) end
   elseif t == 'slider' then
    if string.find(kl, 'yawoffset', 1, true) then set_it(k, utils.clamp(180, info.min or -180, info.max or 180))
    elseif string.find(kl, 'desyncamount', 1, true) then set_it(k, utils.clamp(58, info.min or 0, info.max or 58))
    elseif flat == 'aafakelaglimit' or flat == 'aafakelagmaxchoke' then
     ST.lag_key, ST.lag_min, ST.lag_max = k, info.min or 1, info.max or 15
     local lim = utils.clamp(H.lag_limit(globals.realtime()), ST.lag_min, ST.lag_max)
     if set_it(k, lim) then ST.lag_value = lim end
    elseif flat == 'aafakelagvariance' then set_it(k, info.min or 0) end
   end
  elseif pref == 'Misc.' then
   if t == 'checkbox' then
    if string.find(kl, 'bhop', 1, true) or string.find(kl, 'bunny', 1, true) then
     ST.k_bh = k; set_it(k, CFG.mv_bh)
    elseif string.find(kl, 'strafe', 1, true) then
     ST.k_as = k; set_it(k, CFG.mv_as)
    elseif string.find(kl, 'knifebot', 1, true) or string.find(kl, 'zeusbot', 1, true) then
     set_it(k, true)
    elseif string.find(kl, 'watermark', 1, true) or string.find(kl, 'keybind', 1, true) then
     set_it(k, false)
    end
   elseif t == 'combo' and string.find(kl, 'strafetype', 1, true) then
    ST.k_ast = k
    H.strafe_type(k, info)
   end
  end
 end
end
function H.repair(k)
 if not k or ST.pending_settings[k] ~= nil then return end
 local want = ST.desired[k]
 if want == nil or not ui.get_setting then return end
 local ok, actual = pcall(ui.get_setting, k)
 if not ok or actual == nil or actual == want then return end
 if type(want) == 'table' then
  if not want.Mode or type(actual) ~= 'table' then return end
  if actual.Mode == want.Mode and (actual.Key or 'None') == want.Key then return end
 end
 if H.setting(k, want) then TEL.repairs = TEL.repairs + 1 end
end
function H.recheck_start()
 ST.only_misc = false
 ST.recheck, ST.key_batch, ST.key_pos = 1, nil, 1
end
function H.recheck_step()
 ST.recheck = nil
end
function H.check_movement()
end
function H.apply_setup()
 if ST.standby then return end
 ST.game_known, ST.recheck, ST.key_batch = {}, nil, nil
 ST.k_as, ST.k_ast, ST.k_bh = nil, nil, nil
 ST.k_dtb, ST.k_dtk, ST.k_hsb, ST.k_hsk = {}, {}, {}, {}
 ST.enabled_keys, ST.lag_key = {}, nil
 ST.info = {}; ST.lag_value = nil
 H.sanitize_base()
 H.recheck_start()
 ST.visual_job = nil
 H.apply_visuals()
 H.apply_sky()
 ST.lexp = ''
 H.apply_exp(CACHE.wc)
 if CFG.t_en then H.scan_tag(true) end
 ST.move_check_at = globals.realtime() + 0.6
end
function H.opt_filter(k, v)
 local o = H.opt
 if not o or type(v) ~= 'boolean' then return v end
 local kl = string.gsub(string.lower(tostring(k)), '[%s_%-]', '')
 if not string.find(kl, '^visuals') and not string.find(kl, '^world') then return v end
 if o.chams:get() and (string.find(kl, 'chams', 1, true) or string.find(kl, 'glow', 1, true) or string.find(kl, 'rim', 1, true)) then return false end
 if o.esp:get() and kl == 'visuals.esp.enabled' then return false end
 if o.lite:get() and string.find(kl, '^visuals%.esp%.') and (string.find(kl, 'weapon', 1, true) or string.find(kl, 'ammo', 1, true) or string.find(kl, 'flag', 1, true) or string.find(kl, 'behind', 1, true)) then return false end
 if o.world:get() and string.find(kl, 'night', 1, true) then return false end
 return v
end
do
 local saved
 local function effects()
  local off = H.opt.fx:get()
  local list = {{UI.v_tr, 'v_tr'}, {UI.v_wf, 'v_wf'}, {UI.v_dmg, 'v_dmg'}, {UI.v_nade, 'v_nade'}, {UI.v_snow, 'v_snow'}, {UI.v_osa, 'v_osa'}}
  if off and not saved then
   saved = {}
   for _, it in ipairs(list) do saved[it[2]] = it[1]:get(); it[1]:set(false); CFG[it[2]] = false end
  elseif not off and saved then
   for _, it in ipairs(list) do it[1]:set(saved[it[2]]); CFG[it[2]] = saved[it[2]] end
   saved = nil
  end
 end
 local function visuals() H.mark_vis_dirty() end
 local function sky()
  if H.opt.world:get() then pcall(client.reset_sky) else H.apply_sky() end
  H.mark_vis_dirty()
 end
 H.opt.fx:on_change(effects)
 H.opt.chams:on_change(visuals); H.opt.esp:on_change(visuals); H.opt.lite:on_change(visuals)
 H.opt.world:on_change(sky)
 H.opt.weather:on_change(visuals); H.opt.bloom:on_change(visuals)
 client.delay_call(1, function() effects(); sky() end)
end
UI.g_cfg:button('Open logs (F8)', function() con_win:set_open(true) end)
UI.g_cfg:button('Re-apply settings', function()
 if ST.standby then return end
 ST.info = {}
 H.sanitize_base()
 ST.request_setup = true
 H.recheck_start()
 H.mark_vis_dirty()
end)
UI.g_cfg:button('Save config', function()
 if ST.standby then return end
 local payload = {ver = 8, gui = win:export(), kb = {ST.kb_nx, ST.kb_ny}, wm = {ST.wm_nx, ST.wm_ny}}
 payload.gui.t_en = false
 storage.set('bw_cfg_v8', payload)
 task.spawn(function()
  pcall(makefolder, C.dir)
  local ok = pcall(writefile, C.cfg, utils.json_encode(payload))
  gui.notify(ok and 'saved' or 'save failed', {title = 'Drama', duration = 2, color = {CFG.ar, CFG.ag, CFG.ab}})
 end)
end)
CON.cl:button('Reset stats', function()
 if not ST.reset_until or globals.realtime() > ST.reset_until then
  ST.reset_until = globals.realtime() + 3
  gui.notify('press reset again to clear stats', {title = 'Drama', duration = 3})
  return
 end
 ST.reset_until = nil
 TEL.cam_gaps, TEL.cam_frames, TEL.pose_max, TEL.line_max, TEL.draw_max, TEL.deferred, TEL.bt_drop = 0, 0, 0, 0, 0, 0, 0
 TEL.scans, TEL.views, TEL.short, TEL.limited = 0, 0, 0, 0
 TEL.t0 = globals.realtime()
 TEL.head_aim, TEL.aimed = 0, 0
 TEL.repairs = 0
 TEL.probes, TEL.positive, TEL.edges = 0, 0, 0
 TEL.swaps, TEL.matched, TEL.replies = 0, 0, 0
 for _, p in pairs(RES.pending) do p.metrics, p.unclassified = nil, nil end
 TEL.saved, TEL.pruned, TEL.early, TEL.reply, TEL.gaps_menu, ST.scan_peak = 0, 0, 0, 0, 0, 0
 TEL.native_in, TEL.native_on, TEL.ui_lost = 0, 0, 0
 TEL.rnd, TEL.k, TEL.d, TEL.sh, TEL.af, TEL.h, TEL.m, TEL.dmg, TEL.vt = 0, 0, 0, 0, 0, 0, 0, 0, 0
 TEL.pend, TEL.mr, TEL.hg, TEL.wep, TEL.racc, TEL.rstat, TEL.dlog, TEL.slog = {}, {}, {}, {}, {}, {}, {}, {}
 TEL.sp_n, TEL.sp_s, TEL.sp_h, TEL.sp_c, TEL.sp_d, TEL.sp_b = 0, 0, 0, 0, 0, 0
 TEL.ht_n, TEL.ht_s, TEL.ht_h, TEL.ht_c, TEL.ht_d = 0, 0, 0, 0, 0
 TEL.fs, TEL.fn, TEL.fmin, TEL.ps, TEL.pn, TEL.pmax = 0, 0, 999, 0, 0, 0
 TEL.pst, TEL.qpn = 0, 0
 H.refresh_con(true)
end)
function H.res_new(slot)
 local tr = slot and RES.traits[slot] or nil
 return {
  buckets = {}, conds = {}, snaps = {}, sring = {}, sidx = 0,
  last_stk = -1, last_ptk = -1, hsrv = -1, hsync = false,
  bsrv = -1, bval = 0, has_ab = (tr and tr.has_ab) or false,
  max_d = 58, jsign = (tr and tr.jsign) or 1,
  gdir = tr and tr.gdir or nil, gat = (tr and tr.gat) or -100,
  gstep = 0, gsign = 1, gat_s = -10,
  astep = 0, asign = 1, acond = 2, aph = 1, amode = 'auto',
  total_misses = 0,
  memo = {}, mring = {}, midx = 0,
 }
end
function H.res_save_traits(slot, p)
 if slot and p then
  RES.traits[slot] = {has_ab = p.has_ab, jsign = p.jsign, gdir = p.gdir, gat = p.gat}
 end
end
function H.res_bkt(p, cond, ph, no_create)
 local c = (type(cond) == 'number' and cond >= 1 and cond <= 5) and cond or 2
 local f = (ph == 2) and 2 or 1
 local k = c * 2 + f - 1
 local b = p.buckets[k]
 if not b and not no_create then
  b = {
   key = k, cond = c, ph = f, ep = 1, step = 0, sign = 1, slock = false, skip_d = nil,
   locked = 0, lat = -10, ltk = -1, lsrv = nil, lbul = 0, lhits = 0, lstr = 0,
   ab_at = -10, ab_prev = nil, ab_tk = nil, pre_s = nil, pre_tk = nil, mat = -10,
  }
  p.buckets[k] = b
 end
 return b
end
function H.res_mirror_twin(p, cond, ph, step, sign, now)
 if not p or step <= 0 or not sign then return end
 local cs = p.conds[cond]
 if not (cs and cs.pc <= cs.ju) then return end
 local twin = H.res_bkt(p, cond, ph == 2 and 1 or 2)
 if twin and twin.locked == 0 then
  twin.sign = -sign
  twin.slock = true
  twin.step = step
  twin.mat = now
  twin.ep = twin.ep + 1
 end
end
function H.res_proactive(p, slot, tk, yaw, md, cond, ph, sample, snap, now)
 if cond ~= 1 and p.gstep > 0 and (now - (p.gat_s or -10)) <= 8.0 then
  local cs = p.conds[cond]
  local sgn = p.gsign or 1
  if cs and cs.pc <= cs.ju and p.gph and p.gph ~= ph then sgn = -sgn end
  return p.gstep, sgn, 'mem'
 end
 if p.gdir and (now - (p.gat or -100)) <= 35.0 then
  return 1, p.gdir, 'trc'
 end
 if now >= (p.fs_at or 0) then
  p.fs_at = now + (ST.slow and 0.28 or 0.16)
  local gs = H.res_guess_fs(slot, yaw, md, tk)
  if gs then p.fs_sign, p.fs_seen = gs, now end
 end
 if p.fs_sign and (now - (p.fs_seen or -10)) <= 0.45 then
  return 1, p.fs_sign, 'fs'
 end
 local myaw = (sample and sample.resolverMovingYaw) or (snap and snap.myaw)
 local mat = (sample and sample.resolverMovingAt) or (snap and snap.mat)
 local lby = (sample and sample.lby) or (snap and snap.lby)
 if cond ~= 1 and type(myaw) == 'number' and type(mat) == 'number' and type(tk) == 'number' and math.abs(tk - mat) <= 18 then
  local dm = utils.normalize_yaw(myaw - yaw)
  if math.abs(dm) >= 15 then
   return 1, (dm > 0) and 1 or -1, 'mot'
  end
 end
 local jump = tonumber(sample and sample.resolverJump) or 0
 local hj = sample and (sample.resolverJitter == true or (tonumber(sample.resolverJitter) or 0) ~= 0)
 if hj and math.abs(jump) >= 15 then
  local bf = resolver.get_builtin and resolver.get_builtin(slot, tk, 'bruteforce') or nil
  if type(bf) == 'number' then
   local bd = utils.normalize_yaw(bf - yaw)
   if math.abs(bd) >= 16 then return 1, (bd > 0) and 1 or -1, 'jit' end
  end
  return 1, (jump > 0) and -1 or 1, 'jit'
 end
 if cond == 4 and type(lby) == 'number' and type(myaw) == 'number' and math.abs(utils.normalize_yaw(lby - myaw)) <= 14 then
  local dl = utils.normalize_yaw(lby - yaw)
  if math.abs(dl) >= 16 then return 1, (dl > 0) and 1 or -1, 'mot' end
 end
 return 0, 1, 'auto'
end
function H.res_bullets(slot, tk)
 if not resolver or not resolver.get_bullets then return 0 end
 local raw = resolver.get_bullets(slot, tk)
 if type(raw) == 'number' then return raw end
 if type(raw) == 'table' then return #raw end
 return 0
end
function H.res_guess_fs(slot, yaw_ref, md, tk)
 if not H.pose_take(2) then return nil end
 md = utils.clamp(md or 58, 10, 58)
 local ok1, bp = pcall(entity.get_hitboxes, slot, utils.normalize_yaw(yaw_ref + md), tk)
 local ok2, bn = pcall(entity.get_hitboxes, slot, utils.normalize_yaw(yaw_ref - md), tk)
 local function hpos(bs)
  if type(bs) ~= 'table' then return nil end
  for i = 1, #bs do
   local bx = bs[i]
   if bx and bx.origin and H.ngrp(bx.group or bx.name) == 'head' then return bx.origin end
  end
  return nil
 end
 local hp, hn = ok1 and hpos(bp) or nil, ok2 and hpos(bn) or nil
 if not hp or not hn then return nil end
 local mx, my, mz = entity.get_eye_position()
 if not mx then return nil end
 local me = vector.new(mx, my, mz)
 local pos, neg = H.clear_path(me, hp), H.clear_path(me, hn)
 if pos ~= nil and neg ~= nil and pos ~= neg then return pos and -1 or 1 end
 return nil
end
function H.res_sync(p, slot, max_c, force)
 local srv = globals.server_tick() or -1
 if not force and max_c < 32 and p.hsync and p.hsrv == srv then return end
 local gap = (p.last_stk >= 0 and srv >= p.last_stk) and (srv - p.last_stk) or 99
 local cnt = (max_c >= 32) and 32 or ((not force and p.hsync and gap <= 4) and 4 or max_c)
 p.hsrv = srv
 local ok, hist = pcall(entity.get_history, slot, cnt)
 if not ok or type(hist) ~= 'table' or #hist == 0 then return end
 p.hsync = true
 for i = 1, #hist do
  local h = hist[i]
  if type(h) == 'table' and type(h.tick) == 'number' then
   local stk = h.tick
   local pkt = (type(h.resolverPacket) == 'number') and h.resolverPacket or ((type(h.packetId) == 'number') and h.packetId or nil)
   local cond = (type(h.resolverCond) == 'number' and h.resolverCond >= 1 and h.resolverCond <= 5) and math.floor(h.resolverCond) or 2
   local smax = (type(h.resolverMax) == 'number') and utils.clamp(h.resolverMax, 10, 58) or nil
   local sj = tonumber(h.resolverJump) or 0
   local hj = (h.resolverJitter == true) or (type(h.resolverJitter) == 'number' and math.abs(h.resolverJitter) > 0)
   if smax then p.max_d = smax end
   if sj ~= 0 then p.jsign = (sj > 0) and -1 or 1 end
   local ex = p.snaps[stk]
   local jon = ex and ex.jon or false
   local sph = ex and ex.ph or 1
   if stk > p.last_ptk then
    p.last_ptk = stk
    p.acond = cond
    local cs = p.conds[cond]
    if not cs then cs = {pc = 0, ju = -1, lfp = nil, pp = nil, py = nil, ldy = 0, ljph = nil}; p.conds[cond] = cs end
    if pkt ~= nil and pkt ~= cs.pp then
     cs.pc = cs.pc + 1
     cs.pp = pkt
     local dy = 0
     if type(h.yaw) == 'number' then
      if type(h.resolverPrevYaw) == 'number' then dy = utils.normalize_yaw(h.yaw - h.resolverPrevYaw)
      elseif cs.py ~= nil then dy = utils.normalize_yaw(h.yaw - cs.py) end
      cs.py = h.yaw
     end
     if hj then cs.ju = cs.pc + 10 end
     if math.abs(dy) > 15 then
      if (math.abs(cs.ldy) > 15 and dy * cs.ldy < 0) or (cs.lfp and cs.pc - cs.lfp <= 10) then cs.ju = cs.pc + 10 end
      cs.lfp = cs.pc
      cs.ljph = (dy > 0) and 1 or 2
      cs.ldy = dy
     elseif sj ~= 0 then cs.ljph = (sj > 0) and 1 or 2 end
    elseif hj then cs.ju = cs.pc + 10 end
    jon = (cs.pc <= cs.ju)
    sph = jon and ((hj and sj ~= 0 and (sj > 0 and 1 or 2)) or cs.ljph or (pkt and (bit.band(pkt, 1) + 1)) or 1) or 1
    p.aph = sph
   elseif not ex then
    jon = hj
    if jon then
     local dj = (sj ~= 0) and sj or ((type(h.yaw) == 'number' and type(h.resolverPrevYaw) == 'number') and utils.normalize_yaw(h.yaw - h.resolverPrevYaw) or 0)
     sph = (dj ~= 0) and ((dj > 0) and 1 or 2) or (pkt and (bit.band(pkt, 1) + 1)) or 1
    else sph = 1 end
   end
   if ex then
    if i >= #hist - 1 then
     ex.cond = cond; ex.max = smax or ex.max; ex.yaw = h.yaw
     ex.myaw = h.resolverMovingYaw; ex.mat = h.resolverMovingAt; ex.lby = h.lby
     ex.jon = jon; ex.ph = sph
    end
   else
    p.sidx = (p.sidx % 48) + 1
    if p.sring[p.sidx] ~= nil then p.snaps[p.sring[p.sidx]] = nil end
    p.sring[p.sidx] = stk
    p.snaps[stk] = {
     tick = stk, cond = cond, max = smax or p.max_d, yaw = h.yaw,
     myaw = h.resolverMovingYaw, mat = h.resolverMovingAt, lby = h.lby, jon = jon, ph = sph,
    }
   end
   if stk > p.last_stk then p.last_stk = stk end
  end
 end
end
function H.res_snap(p, tk, max_d)
 if type(tk) ~= 'number' then return nil end
 local r = math.floor(tk + 0.5)
 local f = math.floor(tk)
 local best = p.snaps[tk] or p.snaps[r] or p.snaps[f]
 if best then return (not max_d or math.abs(tk - best.tick) <= max_d) and best or nil end
 local bd = max_d and (max_d + 0.001) or 1e9
 for i = 1, #p.sring do
  local k = p.sring[i]
  if k ~= nil and p.snaps[k] then
   local d = math.abs(tk - k)
   if d < bd then bd = d; best = p.snaps[k] end
  end
 end
 return best
end
function H.res_lock(p, b, step, sign, now, tk, bul)
 if tk and tk < b.ltk then return end
 p.active_at = now
 if b.locked == step and (sign == nil or b.sign == sign) then b.lhits = (b.lhits or 1) + 1
 else b.lhits = 1 end
 b.lstr = 0; b.locked = step; b.step = step
 if sign ~= nil then b.sign = sign end
 b.slock = true; b.skip_d = nil; b.pre_s = nil; b.pre_tk = nil
 b.lat = now
 if b.ab_tk == nil or (tk and tk > b.ab_tk) then b.ab_at = -10; b.ab_prev = nil; b.ab_tk = nil end
 b.ltk = tk or b.ltk
 local srv = globals.server_tick()
 b.lsrv = (srv and srv >= 0) and srv or nil
 b.lbul = bul; b.ep = b.ep + 1
 local mult = C.rmult[step]
 if p and mult and mult ~= 0 and b.sign then
  p.gdir = (mult > 0) and b.sign or -b.sign
  p.gat = now
 end
 if p and b.cond ~= 1 then
  p.gstep, p.gsign, p.gph, p.gat_s = step, b.sign or 1, b.ph, now
 end
 H.res_mirror_twin(p, b.cond, b.ph, step, b.sign, now)
end
function H.res_advance(cur, b, md)
 md = utils.clamp(md or 58, 10, 58)
 local win_d = math.min(14, md * 0.4)
 local nxt = cur + 1
 while nxt <= 5 do
  if b.skip_d ~= nil then
   if math.abs(b.sign * (C.rmult[nxt] or 0) * md - b.skip_d) > win_d then return nxt end
   nxt = nxt + 1
  else return nxt end
 end
 return 0
end
function H.res_note_miss(slot, cmd, reason_str, miss_num, tick_hint)
 miss_num = tonumber(miss_num) or tonumber(reason_str)
 if not slot or slot <= 0 or not entity.is_enemy(slot) then return end
 if cmd and RES.seen_miss[cmd] then return end
 local lr = string.lower(tostring(reason_str or ''))
 local known_other = (miss_num == 1 or miss_num == 3 or miss_num == 4 or miss_num == 5)
  or string.find(lr, 'spread', 1, true) ~= nil
  or string.find(lr, 'occlu', 1, true) ~= nil
  or string.find(lr, 'death', 1, true) ~= nil
  or string.find(lr, 'lag compensation', 1, true) ~= nil
  or string.find(lr, 'predict', 1, true) ~= nil
 if known_other then
  if miss_num == 5 or string.find(lr, 'predict', 1, true) then ST.predict_until = globals.realtime() + 0.8 end
  if cmd then RES.seen_miss[cmd] = globals.realtime() end
  return
 end
 local is_res = (miss_num == 2)
  or string.find(lr, 'resolv', 1, true) ~= nil
  or string.find(lr, 'correc', 1, true) ~= nil
 if not is_res or not CFG.res_en then return end
 if cmd then RES.seen_miss[cmd] = globals.realtime() end
 local pend = cmd and RES.pending[cmd] or nil
 if pend and (pend.slot ~= slot or pend.hit) then return end
 local gtk = tonumber((pend and pend.tick) or tick_hint)
 local trusted = pend and pend.trusted or (not pend and gtk and (resolver.trusts_public(slot, gtk) or resolver.fired_at(slot, gtk)))
 local p = RES.players[slot]
 if not p then p = H.res_new(slot); RES.players[slot] = p end
 local now = globals.realtime()
 if pend and p.last_hit and pend.at < p.last_hit then return end
 p.total_misses = p.missed_at and now - p.missed_at > UI.res_reset:get() and 1 or p.total_misses + 1
 p.missed_at = now
 if trusted then return end
 p.active_at = now
 local snap = pend and pend.snap
 if not snap then
  H.res_sync(p, slot, 12)
  snap = (gtk and H.res_snap(p, gtk, 4)) or p.snaps[p.last_stk]
 end
 local mc = (pend and pend.hsn and pend.cond) or (snap and snap.cond) or p.acond
 local ph = (pend and pend.hsn and pend.ph) or (snap and snap.ph) or p.aph
 local b = H.res_bkt(p, mc, ph)
 local pstep = pend and pend.step or p.astep or 0
 if b.locked ~= 0 and pstep ~= b.locked then return end
 if gtk and gtk < b.ltk then return end
 if pend and pstep ~= b.step and b.step ~= 0 then return end
 if b.locked ~= 0 and (b.lhits or 1) >= 2 and (b.lstr or 0) < 1 then
  b.lstr = 1
  b.ep = b.ep + 1
  return
 end
 local first_ab = false
 if (now - (b.ab_at or -10)) <= 2.0 then
  first_ab = not p.has_ab
  p.has_ab = true
 end
 if not b.slock then
  if pend and pstep > 0 and pend.sign then
   b.sign = pend.sign
   b.step = pstep
   b.slock = true
   if pend.mode == 'fs' then p.fs_sign = -pend.sign; p.fs_seen = now end
   if pend.mode == 'trc' then p.gdir = -pend.sign; p.gat = now end
  elseif b.cond ~= 1 and p.gstep > 0 and (now - (p.gat_s or -10)) <= 8.0 and b.step == 0 then
   b.sign = p.gsign or 1
   b.step = p.gstep
   b.slock = true
  else
   local yr = snap and snap.yaw
   local bd = nil
   if type(yr) == 'number' and resolver.get_builtin then
    local bf = (pend and pend.foot) or resolver.get_builtin(slot, gtk)
    if type(bf) == 'number' then bd = utils.normalize_yaw(bf - yr) end
   end
   b.skip_d = bd
   local s = nil
   if bd and math.abs(bd) >= 16 then
    s = (bd > 0) and -1 or 1
   elseif type(yr) == 'number' then
    s = H.res_guess_fs(slot, yr, p.max_d, gtk)
    if not s and snap then
     if type(snap.myaw) == 'number' and type(snap.mat) == 'number' and math.abs(snap.tick - snap.mat) <= 128 then
      local dm = utils.normalize_yaw(snap.myaw - yr)
      if math.abs(dm) >= 12 then s = (dm > 0) and 1 or -1 end
     end
     if not s and type(snap.lby) == 'number' then
      local dl = utils.normalize_yaw(snap.lby - yr)
      if math.abs(dl) >= 18 then s = (dl > 0) and -1 or 1 end
     end
    end
   end
   if not s and p.gdir and (now - (p.gat or -100)) <= 45 then s = p.gdir end
   b.sign = s or p.jsign
   b.slock = true
  end
 end
 local prev_s = b.step
 b.locked = 0; b.lat = -10; b.pre_s = nil; b.pre_tk = nil
 local md = (snap and snap.max) or p.max_d
 if b.step == pstep then
  local pair = first_ab and b.ab_prev == pstep and C.rpair[pstep] or nil
  if pair then
   b.step = pair; b.pre_s = pstep; b.pre_tk = b.ab_tk
  else
   b.step = H.res_advance(pstep, b, md)
   if b.step == 0 then b.slock = false; b.skip_d = nil end
  end
 elseif b.step == 0 then
  b.step = H.res_advance(0, b, md)
 end
 if b.step ~= prev_s then b.mat = now end
 if b.cond ~= 1 then
  p.gstep, p.gsign, p.gph, p.gat_s = b.step, b.sign or 1, b.ph, now
 end
 if b.step > 0 then H.res_mirror_twin(p, b.cond, b.ph, b.step, b.sign, now) end
 b.ep = b.ep + 1
end
function H.res_learn_now(e, me)
 if ST.standby or not CFG.res_en or not CFG.res_cv or not entity.trace_hitboxes then return end
 local tk = e.tick
 if type(tk) ~= 'number' then return end
 local slot = e.victim
 if not slot or slot <= 0 or slot == me or not entity.is_enemy(slot) then return end
 if (tonumber(e.damage) or 0) <= 0 then return end
 local hb = H.ngrp(e.group)
 if hb ~= 'head' and hb ~= 'neck' then return end
 local own = e.shooter == me and e.cmdNumber and RES.pending[e.cmdNumber]
 if not e.start or not e.impact then return end
 local seg = e.impact - e.start
 if seg.Magnitude <= 0.001 then return end
 if resolver.trusts_public(slot, tk) or resolver.fired_at(slot, tk) then return end
 local ex = RES.players[slot]
 local pt = ex or H.res_new(slot)
 if not H.pose_take(5) then return 'retry' end
 local snap = own and own.slot == slot and own.snap or H.res_snap(pt, tk, 2)
 if not snap then
  H.res_sync(pt, slot, math.min(32, math.max(8, (globals.server_tick() or tk) - math.floor(tk) + 4)), true)
  snap = H.res_snap(pt, tk, 2)
 end
 if not snap or type(snap.yaw) ~= 'number' then H.pose_refund(5); return end
 local failed = false
 local rend = e.impact + seg.Unit * 64
 local y, md = snap.yaw, utils.clamp(snap.max or pt.max_d, 10, 58)
 local function th(fy)
  local ok, tr = pcall(entity.trace_hitboxes, slot, e.start, rend, fy, tk)
  if not ok then failed = true; return false end
  if type(tr) ~= 'table' then return false end
  local g = H.ngrp(tr.group)
  return g == hb
 end
 local hnf = th(utils.normalize_yaw(y - md))
 local hpf = th(utils.normalize_yaw(y + md))
 if hnf and hpf then H.pose_refund(3); return end
 local hits = (hnf and 1 or 0) + (hpf and 1 or 0)
 local hnh = th(utils.normalize_yaw(y - md * 0.5))
 if hnh then hits = hits + 1; if hits > 1 then H.pose_refund(2); return end end
 local hph = th(utils.normalize_yaw(y + md * 0.5))
 if hph then hits = hits + 1; if hits > 1 then H.pose_refund(1); return end end
 local hz = th(utils.normalize_yaw(y))
 if hz then hits = hits + 1 end
 if failed then return 'retry' end
 if hits ~= 1 then return end
 if not ex then RES.players[slot] = pt end
 local b = H.res_bkt(pt, snap.cond or 2, snap.ph or 1)
 if tk < b.ltk then return end
 local now = globals.realtime()
 if own and own.step > 0 and b.ltk == tk then return end
 local bul = H.res_bullets(slot, globals.server_tick())
 if hz then H.res_lock(pt, b, 5, nil, now, tk, bul)
 elseif hnf then H.res_lock(pt, b, 1, -1, now, tk, bul)
 elseif hpf then H.res_lock(pt, b, 1, 1, now, tk, bul)
 elseif hnh then H.res_lock(pt, b, 3, -1, now, tk, bul)
 elseif hph then H.res_lock(pt, b, 3, 1, now, tk, bul) end
 return nil
end
function H.drain_learn()
 local q = RES.q
 if ST.standby or not q[1] or ST.learn_frame == ST.rf then return end
 ST.learn_frame = ST.rf
 local now = globals.realtime()
 while q[1] and now - q[1].at > 0.32 do table.remove(q, 1) end
 if q[1] then
  if H.res_learn_now(q[1].e, q[1].me) == 'retry' then
   TEL.deferred = TEL.deferred + 1
  else
   table.remove(q, 1)
  end
 end
end
client.every(0.05, function()
 if ST.standby then return end
 local q = ST.export_queue
 if q and con_win:is_open() then
  for i = 1, math.min(4, #q) do
   local item = table.remove(q, 1)
   H.export_field(item[1], item[2])
  end
  if not q[1] then ST.export_queue = nil end
  return
 end
 if RES.q[1] and not ST.menu_open and (not ST.visual_job or RES.q[1].me == RES.q[1].e.shooter) then
  H.drain_learn()
 elseif ST.visual_job and ST.visual_frame ~= ST.rf and not ST.vis_dirty and not client.key_state('Mouse1') and not ui.is_menu_open() then
  if not H.safe('vis', H.apply_visuals) then ST.visual_job = nil end
 end
end)
function H.fwd_for(m, deg)
 local r = math.rad(deg)
 local sn, cs = math.sin(r), math.cos(r)
 if m == 1 then return vector.new(-sn, 0, -cs)
 elseif m == 2 then return vector.new(sn, 0, -cs)
 elseif m == 3 then return vector.new(-sn, 0, cs)
 elseif m == 4 then return vector.new(sn, 0, cs)
 elseif m == 5 then return vector.new(cs, 0, sn)
 elseif m == 6 then return vector.new(cs, 0, -sn)
 elseif m == 7 then return vector.new(-cs, 0, sn) end
 return vector.new(-cs, 0, -sn)
end
function H.yaw_dir(deg)
 local r = math.rad(deg)
 return vector.new(-math.sin(r), 0, -math.cos(r))
end
function H.cover_side(eye, enemy, dir)
 local wall = H.line(eye, eye + dir * 24)
 if not wall then return nil end
 local reach = wall.hit and math.max(0, 24 * (wall.fraction or 0) - 1) or 24
 local near = H.clear_path(enemy, eye + dir * math.min(reach, 9))
 local far = H.clear_path(enemy, eye + dir * reach)
 if near == nil or far == nil then return nil end
 return (near and 0 or 2) + (far and 0 or 1)
end
function H.eval_freestand(eye, enemy_eye, slot)
 if not enemy_eye then return 0 end
 local d = enemy_eye - eye
 local yaw = math.deg(math.atan2(-d.X, -d.Z))
 local left = H.yaw_dir(yaw + 90)
 local a = H.cover_side(eye, enemy_eye, left)
 local b = H.cover_side(eye, enemy_eye, left * -1)
 if a == nil or b == nil then return ST.fs_slot == slot and ST.fs or 0 end
 ST.fs_base = yaw + 180
 if a == b then return 0 end
 return a > b and 1 or -1
end
function H.anti_brute(slot, cmd, tick)
 if not CFG.ab_en or not slot or not entity.is_enemy(slot) then return end
 local now = globals.realtime()
 ST.threat, ST.threat_at = slot, now
 ST.ready_until = now + 0.32
 local t = ST.ab_time[slot]
 if t and now - t.at < 0.6 and ((cmd and t.cmd == cmd) or (tick and t.tick == tick) or now - t.at < 0.035) then return end
 local prev_st = (t and now - t.at < 7.5) and (ST.ab_stage[slot] or 0) or 0
 ST.ab_stage[slot] = (prev_st % 3) + 1
 ST.ab_flip[slot] = ST.ab_stage[slot] ~= 2
 ST.ab_time[slot] = {cmd = cmd, tick = tick, at = now}
 ST.ab_cnt = ST.ab_cnt + 1
 ST.ab_t = now
end
function H.calibrate_cam(cx)
 local _, yaw = client.camera_angles()
 local ok, cam = pcall(camera.get)
 local p = (ok and type(cam) == 'table' and cam.position) or nil
 if not p then
  local x, y, z = client.camera_position()
  if x then p = vector.new(x, y, z) end
 end
 if not yaw or not p then return end
 local best, bs = nil, math.huge
 for m = 1, 8 do
  local q = p + H.fwd_for(m, yaw) * 400
  local sx = renderer.world_to_screen(q.X, q.Y, q.Z)
  if sx and math.abs(sx - cx) < bs then best, bs = m, math.abs(sx - cx) end
 end
 if best and bs < cx * 0.25 then
  ST.cb_mode = best
  local q = p + H.fwd_for(best, yaw) * 400 + H.fwd_for(best, yaw - 90) * 150
  local sx = renderer.world_to_screen(q.X, q.Y, q.Z)
  if sx then ST.cb_rdeg = (sx > cx) and -90 or 90 end
 end
end
function H.finish_drag()
 if ST.drag == 'kb' then storage.set('bw_kb_pos', {ST.kb_nx, ST.kb_ny})
 elseif ST.drag == 'wm' then storage.set('bw_wm_pos', {ST.wm_nx, ST.wm_ny})
 elseif ST.drag == 'th' then
  -- Target HUD позиционируется слайдерами UI.th_x/th_y (0..1000) — драг просто двигает их,
  -- значения и так сохраняются в конфиг сами (это flag-контролы), доп. storage не нужен.
 end
 ST.drag = nil
end
function H.on_panel(mx, my)
 for _, r in pairs(ST.rects or {}) do
  if mx >= r[1] and mx <= r[1] + r[3] and my >= r[2] and my <= r[2] + r[4] then return true end
 end
 return false
end
function H.draw_panels(sw, sh, sc, ar, ag, ab, anim_k, menu_open)
 local show_wm = CFG.wm_en and (#ST.wm > 0 or (CFG.wm_i[1] and ST.logo))
 ST.wm_cw = math.max(ST.wm_tw, ST.wm_cw + (ST.wm_tw - ST.wm_cw) * anim_k)
 local wm_w = math.min(sw, math.floor(ST.wm_cw + 0.5))
 local wm_h = math.floor(22 * sc + 0.5)
 local wm_x = math.floor(math.max(0, sw - wm_w) * ST.wm_nx + 0.5)
 local wm_y = math.floor(math.max(0, sh - wm_h) * ST.wm_ny + 0.5)
 local kb_row = math.max(H.fsz(11) + 2, math.floor(15 * sc + 0.5))
 local kb_hdr = math.floor(20 * sc + 0.5)
 local show_kb = CFG.kb_en
 local kb_th = show_kb and (kb_hdr + #ST.kb_list * kb_row + (#ST.kb_list > 0 and math.floor(4 * sc) or 0)) or 0
 ST.kb_ch = ST.kb_ch + (kb_th - ST.kb_ch) * anim_k
 local kb_h = math.floor(ST.kb_ch + 0.5)
 local kb_x = math.floor(math.max(0, sw - ST.kb_w) * ST.kb_nx + 0.5)
 local kb_y = math.floor(math.max(0, sh - math.max(kb_hdr, kb_h)) * ST.kb_ny + 0.5)
 local th_on = UI.th_on and UI.th_on:get()
 local th_w, th_h = ST.th_w, ST.th_h
 local th_x = th_on and math.floor((sw - th_w) * UI.th_x:get() / 1000) or 0
 local th_y = th_on and math.floor((sh - th_h) * UI.th_y:get() / 1000) or 0
 if menu_open then
  local mx, my = client.mouse_position()
  local lmb = client.key_state('Mouse1') == true
  ST.rects = {
   kb = (CFG.kb_en and kb_h > 4) and {kb_x, kb_y, ST.kb_w, kb_h} or nil,
   wm = show_wm and {wm_x, wm_y, wm_w, wm_h} or nil,
   th = th_on and {th_x, th_y, th_w, th_h} or nil,
  }
  if lmb and not ST.lmb_prev and not H.over_window(con_win, mx, my) then
   if CFG.kb_en and kb_h > 4 and mx >= kb_x and mx <= kb_x + ST.kb_w and my >= kb_y and my <= kb_y + kb_h then
    ST.drag = 'kb'; ST.drag_ox = mx - kb_x; ST.drag_oy = my - kb_y
   elseif show_wm and mx >= wm_x and mx <= wm_x + wm_w and my >= wm_y and my <= wm_y + wm_h then
    ST.drag = 'wm'; ST.drag_ox = mx - wm_x; ST.drag_oy = my - wm_y
   elseif th_on and mx >= th_x and mx <= th_x + th_w and my >= th_y and my <= th_y + th_h then
    ST.drag = 'th'; ST.drag_ox = mx - th_x; ST.drag_oy = my - th_y
   end
  elseif lmb and ST.drag then
   if ST.drag == 'kb' then
    local nx = utils.clamp(mx - ST.drag_ox, 0, math.max(1, sw - ST.kb_w))
    local ny = utils.clamp(my - ST.drag_oy, 0, math.max(1, sh - math.max(kb_hdr, kb_h)))
    ST.kb_nx = nx / math.max(1, sw - ST.kb_w)
    ST.kb_ny = ny / math.max(1, sh - math.max(kb_hdr, kb_h))
    kb_x, kb_y = math.floor(nx), math.floor(ny)
   elseif ST.drag == 'wm' then
    local nx = utils.clamp(mx - ST.drag_ox, 0, math.max(1, sw - wm_w))
    local ny = utils.clamp(my - ST.drag_oy, 0, math.max(1, sh - wm_h))
    ST.wm_nx = nx / math.max(1, sw - wm_w)
    ST.wm_ny = ny / math.max(1, sh - wm_h)
    wm_x, wm_y = math.floor(nx), math.floor(ny)
   elseif ST.drag == 'th' then
    local nx = utils.clamp(mx - ST.drag_ox, 0, math.max(1, sw - th_w))
    local ny = utils.clamp(my - ST.drag_oy, 0, math.max(1, sh - th_h))
    UI.th_x:set(math.floor(nx / math.max(1, sw - th_w) * 1000))
    UI.th_y:set(math.floor(ny / math.max(1, sh - th_h) * 1000))
   end
  elseif not lmb and ST.drag then
   H.finish_drag()
  end
  ST.lmb_prev = lmb
 else
  if ST.drag then H.finish_drag() end
  ST.lmb_prev = false
 end
 if show_wm then
  local drag_hi = (ST.drag == 'wm')
  H.d_rect(wm_x, wm_y, wm_w, wm_h, 10, 10, 12, 238)
  H.d_out(wm_x, wm_y, wm_w, wm_h, drag_hi and ar or 38, drag_hi and ag or 38, drag_hi and ab or 44, 255, 1)
  H.d_rect(wm_x, wm_y, wm_w, 1, ar, ag, ab, 255)
  local tx = wm_x + math.floor(8 * sc)
  if CFG.wm_i[1] and ST.logo then
   local lw, lh = math.floor(20 * sc), math.floor(11 * sc)
   H.d_tex(ST.logo, tx, wm_y + math.floor((wm_h - lh) * 0.5), lw, lh, 240, 240, 244, 255)
   tx = tx + lw + math.floor(6 * sc)
  end
  if #ST.wm > 0 then
   H.d_txt(tx, wm_y + math.floor(4 * sc), ST.wm, {size = H.fsz(12), font = 'code', align = 'left', outline = true, color = {234, 234, 238, 255}})
  end
 end
 if CFG.kb_en and kb_h > 4 then
  local fa = utils.clamp(ST.kb_ch / kb_hdr, 0, 1)
  local drag_hi = (ST.drag == 'kb')
  H.d_rect(kb_x, kb_y, ST.kb_w, kb_h, 10, 10, 12, math.floor(236 * fa))
  H.d_out(kb_x, kb_y, ST.kb_w, kb_h, drag_hi and ar or 38, drag_hi and ag or 38, drag_hi and ab or 44, math.floor(255 * fa), 1)
  H.d_rect(kb_x, kb_y, ST.kb_w, 1, ar, ag, ab, math.floor(255 * fa))
  H.d_txt(kb_x + math.floor(8 * sc), kb_y + math.floor(4 * sc), 'keybinds', {size = H.fsz(11), font = 'code', align = 'left', outline = true, color = {234, 234, 238, math.floor(255 * fa)}})
  if #ST.kb_list > 0 then
   H.d_txt(kb_x + ST.kb_w - math.floor(8 * sc), kb_y + math.floor(4 * sc), ST.kb_count, {size = H.fsz(11), font = 'code', align = 'right', color = {ar, ag, ab, math.floor(255 * fa)}})
  end
  local active_n = ST.kb_active or {}
  ST.kb_active = active_n
  table.clear(active_n)
  for i, it in ipairs(ST.kb_list) do
   active_n[it.n] = true
   local p = (ST.kb_anim[it.n] or 0) + (1 - (ST.kb_anim[it.n] or 0)) * anim_k
   ST.kb_anim[it.n] = p
   local slide = math.floor((1 - p) * 6)
   local ry = kb_y + kb_hdr + (i - 1) * kb_row
   if ry + kb_row - 3 <= kb_y + kb_h then
    H.d_txt(kb_x + math.floor(8 * sc) - slide, ry, it.n, {size = H.fsz(11), font = 'code', align = 'left', outline = true, color = {216, 216, 222, math.floor(240 * p)}})
    H.d_txt(kb_x + ST.kb_w - math.floor(8 * sc) + slide, ry, it.mode_text, {size = H.fsz(10), font = 'code', align = 'right', outline = true, color = {ar, ag, ab, math.floor(240 * p)}})
   end
  end
  for nm in pairs(ST.kb_anim) do if not active_n[nm] then ST.kb_anim[nm] = nil end end
 end
end
function H.toggle_view(now)
 if now - ST.tp_at < 0.12 then return end
 ST.tp_at = now
 CFG.tp_on = not CFG.tp_on
 TEL.swaps = TEL.swaps + 1
 H.sync_camera()
end
function H.middle(k)
 k = string.lower(tostring(k or ''))
 return k == 'mousebutton3' or k == 'mouse3' or k == 'middle' or k == 'm3'
end
client.set_event_callback('input', function(e)
 if ST.standby or type(e) ~= 'table' or e.kind ~= 'mouse' or not H.middle(e.key) then return end
 if not e.down then ST.m3_down = false; return end
 if ST.m3_down then return end
 if e.typing or not CFG.tp_en or not CFG.tp_m3 then return end
 if ui.is_menu_open() or win:is_open() or con_win:is_open() then return end
 ST.m3_down = true
 H.toggle_view(globals.realtime())
end)
function H.manual(ctrl, mode, down)
 local _, kind = ctrl:get_key()
 if kind == 'Toggle' then
  if mode == 3 then
   ST.manual = 0
  else
   ST.manual = ST.manual == mode and 0 or mode
  end
 elseif down then
  ST.manual = mode
 elseif ST.manual == mode then
  ST.manual = 0
 end
end
function H.lag_limit(now)
 if CFG.rg_en and now < ST.predict_until then return math.min(CFG.aa_fll, 4) end
 if CACHE.ping <= 150 then return CFG.aa_fll end
 if CACHE.ping <= 240 then return math.min(CFG.aa_fll, 11) end
 return math.min(CFG.aa_fll, 8)
end
function H.sample_status()
 if not CFG.rg_en then return end
 local rl = (rage and rage.get_last and rage.get_last()) or nil
 if rl and rl.status and rl.status ~= '' then
  local raw = tostring(rl.status)
  TEL.latest = raw
  if type(rl.target) == 'number' and rl.target > 0 then
   ST.focus_slot, ST.focus_at = rl.target, globals.realtime()
  end
  local p = string.find(raw, '(', 1, true)
  local sh = string.gsub(p and string.sub(raw, 1, p - 1) or raw, '%s+$', '')
  if #sh > 0 then
   if string.find(sh, 'Hitchance', 1, true) == 1 then sh = 'Hitchance' end
   H.inc(TEL.rstat, sh)
  end
  local sl = string.lower(sh)
  if string.find(sl, 'penetration budget', 1, true) or string.find(sl, 'checking wallbang', 1, true) then
   ST.pen_until = globals.realtime() + 0.26
  elseif string.find(sl, 'lag record', 1, true) then
   ST.pen_until = -10
   ST.recover_until = globals.realtime() + 0.23
  end
  ST.rg_act = rl.firing or string.find(sl, 'hitchance', 1, true) ~= nil or string.find(sl, 'stop', 1, true) ~= nil
  ST.in_cd = string.find(sl, 'cooldown', 1, true) ~= nil or string.find(sl, 'reload', 1, true) ~= nil
 else
  ST.rg_act = false
  ST.in_cd = false
 end
end
client.every(1.0, function()
 if ST.standby then return end
 if globals.realtime() >= (ST.next_date or 0) then ST.next_date = globals.realtime() + 60 end
 local now = globals.realtime()
 for cmd, at in pairs(RES.seen_miss) do if now - at > 6 then RES.seen_miss[cmd] = nil end end
 for cmd, v in pairs(RES.pending) do if now - v.at > 6 then RES.pending[cmd] = nil end end
 for cmd, v in pairs(TEL.pend) do if now - (v.at or 0) > 6 then TEL.pend[cmd] = nil end end
end)
client.every(0.10, function()
 if ST.standby then
  if win:is_open() then win:set_open(false) end
  if con_win:is_open() then con_win:set_open(false) end
  return
 end
 local now = globals.realtime()
 if ST.resize and not win:is_open() and not con_win:is_open() then H.safe('size', H.resize_gui) end
 if now >= (ST.lock_at or 0) then
  ST.lock_at = now + 0.85
  H.check_lock()
  if ST.standby then return end
 end
 local game_menu = ui.is_menu_open()
 if game_menu then
  if win:is_open() then win:set_open(false); ST.want_open = true end
  if con_win:is_open() then con_win:set_open(false) end
 elseif ST.was_menu then
  ST.wait_release = client.key_state('Mouse1')
  ST.info = {}
  H.recheck_start()
  ST.move_check_at = 0
  H.mark_vis_dirty()
 end
 ST.was_menu = game_menu
 if not client.key_state('Mouse1') then
  ST.wait_release = false
  if ST.theme_dirty then H.apply_theme() end
  if ST.cam_dirty then H.sync_camera() end
  if ST.fake_dirty then
   ST.fake_dirty = false
   if not H.setting('Visuals.Other.localFake', CFG.tp_fake) then ST.pose_pending = true end
  end
  local n = 0
  for k, v in pairs(ST.pending_settings) do
   H.setting(k, v)
   n = n + 1
   if n == 6 then break end
  end
  if ST.fov_dirty then ST.fov_dirty = false; H.sync_fov_keys() end
  if not game_menu then
   if not ST.first_check and ST.boot_done then ST.first_check = true; H.recheck_start() end
   if now >= (ST.move_check_at or 0) then
    ST.move_check_at = now + 3
    H.check_movement()
    if not ST.recheck and (not ST.k_bh or not ST.k_ast) then ST.recheck = 1; ST.only_misc = true end
   end
   if ST.recheck and n == 0 and not ST.visual_job and not ST.vis_dirty then H.recheck_step() end
  end
 end
 if CFG.aa_fl and ST.lag_key and not game_menu and not ST.wait_release and not (ST.menu_open and client.key_state('Mouse1')) then
  local limit = utils.clamp(H.lag_limit(now), ST.lag_min, ST.lag_max)
  if limit ~= ST.lag_value and H.setting(ST.lag_key, limit) then ST.lag_value = limit end
 end
 H.sample_status()
 if not game_menu and not ST.menu_open and now - CACHE.sample_at > (H.opt.scan:get() and 0.25 or 0.11) and now - ST.view_at < 0.15 then H.update_scan() end
 if con_win:is_open() and win:is_open() then
  if not ST.copen then win:set_open(false) else con_win:set_open(false) end
 end
 if ST.want_open and not game_menu and not con_win:is_open() then
  ST.want_open = false
  pcall(function() win:set_open(true) end)
 end
 CFG.rg_cl = UI.rg_cl:is_active()
 CFG.rg_md = UI.rg_md:is_active()
 CFG.rg_bm = UI.rg_bm:get()
 CFG.rg_sf = UI.rg_sf:get()
 local inv = UI.aa_inv:get()
 if inv and not CFG.aa_inv then ST.inv_key = UI.aa_inv:get_key() end
 CFG.aa_inv = inv
 CFG.js_key = UI.js_key:get()
 CFG.qp_on = UI.qp_en:is_active() == true
 local ml, mr, mb = UI.aa_ml:get(), UI.aa_mr:get(), UI.aa_mb:get()
 if ml ~= ST.prev_ml then H.manual(UI.aa_ml, 1, ml) end
 if mr ~= ST.prev_mr then H.manual(UI.aa_mr, 2, mr) end
 if mb ~= ST.prev_mb then H.manual(UI.aa_mb, 3, mb) end
 ST.prev_ml, ST.prev_mr, ST.prev_mb = ml, mr, mb
 local alt_tp = UI.c_alt:get()
 if ST.tp_alt_prev ~= nil and alt_tp ~= ST.tp_alt_prev and CFG.tp_en and not ST.menu_open then
  local key, mode = UI.c_alt:get_key()
  if key and key ~= 'None' and mode ~= 'Always' and (mode == 'Toggle' or alt_tp)
   and not (CFG.tp_m3 and H.middle(key)) then H.toggle_view(now) end
 end
 ST.tp_alt_prev = alt_tp
 if ST.lexp ~= CACHE.wc then H.apply_exp(CACHE.wc) end
 if not game_menu and not client.key_state('Mouse1') then
  if ST.vis_dirty and now >= ST.vis_at then
   ST.vis_dirty = false
   H.safe('vis', H.apply_visuals)
  end
  if ST.request_setup and not ST.recheck and not ST.vis_dirty and not ST.visual_job then
   ST.request_setup = false
   H.apply_sky()
   ST.lexp = ''
   H.apply_exp(CACHE.wc)
   gui.notify('Drama config applied', {title = 'Drama', duration = 2, color = {CFG.ar, CFG.ag, CFG.ab}})
  end
 end
end)
client.every(0.25, function()
 if ST.standby then return end
 local now = globals.realtime()
 local o = con_win:is_open()
 if o and (not ST.copen or now >= (ST.next_stats or 0)) then
  ST.next_stats = now + 0.75
  H.safe('logs', function() H.refresh_con(not ST.copen and 'auto' or false) end)
 end
 ST.copen = o
 if CFG.t_en then
  local base = (#CFG.t_txt > 0) and CFG.t_txt or 'but worked?'
  local sty = CFG.t_st
  local res = base
  local step = math.floor(now * 3.8)
  if sty == 1 then
   local len = #base
   local pos = step % (len * 2 + 8)
   if pos <= len then res = H.clip(base, math.max(1, pos))
   elseif pos <= len + 6 then res = base
   else res = H.clip(base, math.max(1, len - (pos - (len + 6)))) end
  elseif sty == 2 then
   local len = #base
   local pos = step % (len + 8)
   res = (pos < len) and (H.clip(base, pos) .. C.gl[(step % #C.gl) + 1]) or base
  end
  ST.tag = res
  if not ST.k_tg_t then
   ST.tticks = ST.tticks + 1
   if ST.tticks >= 5 then ST.tticks = 0; H.scan_tag(true) end
  elseif res ~= ST.ltag then
   H.setting(ST.k_tg_t, res)
   ST.ltag = res
  end
 end
 local fps = math.floor(1 / math.max(ST.avg_dt or globals.frametime(), 0.001) + 0.5)
 local ping = math.floor((client.latency() or 0) * 1000 + 0.5)
 TEL.ps = TEL.ps + ping; TEL.pn = TEL.pn + 1
 if ping > TEL.pmax then TEL.pmax = ping end
 local wi = CFG.wm_i
 local parts = {}
 if wi[1] then table.insert(parts, ST.logo and '' or 'Drama') end
 if wi[2] then table.insert(parts, H.clip(CFG.t_en and ST.tag or CFG.t_txt, 22)) end
 if wi[3] then table.insert(parts, tostring(fps) .. ' fps') end
 if wi[4] then table.insert(parts, tostring(ping) .. ' ms') end
 if wi[5] then table.insert(parts, string.format('%.0f tick', 1 / globals.tickinterval())) end
 if wi[6] and os and os.date then
  local ok_d, dt = pcall(function() return os.date('%H:%M') end)
  if ok_d and dt then table.insert(parts, tostring(dt)) end
 end
 local clean = {}
 for _, p in ipairs(parts) do if p ~= '' then table.insert(clean, p) end end
 ST.wm = table.concat(clean, ' | ')
 local room = math.max(1, math.floor((ST.sw - 50 * ST.sc) / (H.fsz(12) * 0.64)))
 ST.wm = H.clip(ST.wm, room)
 local fsz = H.fsz(12)
 local ok_m, mw = pcall(renderer.measure_text, ST.wm, fsz, 'code')
 local logo_pad = (wi[1] and ST.logo) and math.floor(28 * ST.sc) or 0
 ST.wm_tw = math.max(math.floor(70 * ST.sc), math.floor(((ok_m and mw) or (#ST.wm * fsz * 0.58)) + 18 * ST.sc + logo_pad))
 if CFG.kb_en and (not ST.menu_open or now >= (ST.next_binds or 0)) then
  ST.next_binds = now + 0.65
  local list, seen = {}, {}
  local function add_kb(name, mode)
   name = string.lower(tostring(name or ''))
   if name == '' or seen[name] or #list >= 12 then return end
   seen[name] = true
   table.insert(list, {n = H.clip(name, 22), m = string.lower(tostring(mode or 'on'))})
  end
  if ST.manual == 1 then add_kb('manual left', 'on')
  elseif ST.manual == 2 then add_kb('manual right', 'on')
  elseif ST.manual == 3 then add_kb('manual back', 'on') end
  if CFG.qp_on then add_kb('quick peek', 'hold') end
  if CFG.rg_md then add_kb('min dmg (' .. CFG.rg_mdv .. ')', 'hold') end
  if CFG.rg_bm then add_kb('force baim', 'on') end
  if CFG.rg_sf then add_kb('force safe', 'on') end
  if CFG.aa_inv then add_kb('invert side', 'on') end
  if CFG.js_mode == 1 and CFG.js_key then add_kb('air brake', 'hold') end
  local ok_b, all = pcall(ui.get_binds)
  if ok_b and type(all) == 'table' then
   for _, b in pairs(all) do
    if type(b) == 'table' and b.active == true and b.enabled ~= false and b.mode ~= 'Always' then
     local nm = b.name
     if type(nm) ~= 'string' or nm == '' then
      nm = tostring(b.key or ''):match('([^%.]+)$') or ''
     end
     local lnm = string.lower(nm)
     if lnm == 'invert aa' and CFG.aa_inv and b.bind_key == ST.inv_key then nm = 'invert side' end
     if not string.find(lnm, 'thirdperson', 1, true)
      and not string.find(lnm, 'alt key', 1, true)
      and not string.find(lnm, 'manual ', 1, true)
      and not string.find(lnm, 'air brake', 1, true) then
      add_kb(nm, b.mode == 'Hold' and 'hold' or 'on')
     end
    end
   end
  end
  local maxw = math.floor(132 * ST.sc)
  local cw = H.fsz(11) * 0.62
  for _, it in ipairs(list) do
   local w = math.floor((#it.n + #it.m + 5) * cw + 18 * ST.sc)
   it.mode_text = '[' .. it.m .. ']'
   if w > maxw then maxw = w end
  end
  ST.kb_list, ST.kb_count = list, string.format('%02d', #list)
  ST.kb_w = math.min(math.floor(230 * ST.sc), maxw)
 end
end)
function H.mv_basis(yaw)
 local m = ST.mv_mode - 1
 local ys = (bit.band(m, 1) == 0) and 1 or -1
 local rs = (bit.band(m, 2) == 0) and 1 or -1
 local fs = (bit.band(m, 4) == 0) and 1 or -1
 local r = math.rad((yaw or 0) * ys)
 local sn, cs = math.sin(r), math.cos(r)
 return -sn * fs, -cs * fs, cs * rs, -sn * rs
end
function H.move_to(cmd, ox, oz, gx, gz)
 local dx, dz = gx - ox, gz - oz
 local len = math.sqrt(dx * dx + dz * dz)
 if len > ST.mv_prev + 0.4 then ST.mv_bad = ST.mv_bad + 1
 elseif len < ST.mv_prev - 0.4 then ST.mv_bad = math.max(0, ST.mv_bad - 2) end
 ST.mv_prev = len
 if ST.mv_bad >= 10 then ST.mv_mode = (ST.mv_mode % 8) + 1; ST.mv_bad = 0 end
 if len < 5 then cmd.forwardmove = 0; cmd.sidemove = 0; return true end
 local _, yaw = client.camera_angles()
 local fx, fz, rx, rz = H.mv_basis(yaw)
 local ux, uz = dx / len, dz / len
 local spd = (len < 22) and math.max(45, 127 * len / 22) or 127
 cmd.forwardmove = utils.clamp((ux * fx + uz * fz) * spd, -127, 127)
 cmd.sidemove = utils.clamp((ux * rx + uz * rz) * spd, -127, 127)
 return false
end
function H.qp_tick(cmd)
 if not (CFG.qp_en and CFG.qp_on) then
  ST.qp_org = nil; ST.qp_ret = false
  return false
 end
 local lp = entity.get_local_player()
 if not lp then return false end
 local ox, oy, oz = entity.get_origin(lp)
 if not ox then
  local org = CACHE.org
  if not org or globals.realtime() - CACHE.sample_at > 0.12 then return false end
  ox, oy, oz = org.X, org.Y, org.Z
 end
 if not ST.qp_org then
  ST.qp_org = {ox, oy, oz}; ST.qp_ret = false
  return false
 end
 if not ST.qp_ret then return false end
 if math.abs(oy - ST.qp_org[2]) > 70 or (globals.realtime() - ST.qp_t) > 1.6 then
  ST.qp_ret = false; ST.qp_org = {ox, oy, oz}
  return false
 end
 if H.move_to(cmd, ox, oz, ST.qp_org[1], ST.qp_org[3]) then ST.qp_ret = false end
 cmd.buttons = bit.band(cmd.buttons or 0, bit.bnot(C.in_jump))
 return true
end
function H.qp_fire()
 if CFG.qp_en and CFG.qp_on and ST.qp_org and not ST.qp_ret then
  ST.qp_ret = true; ST.qp_t = globals.realtime(); ST.mv_prev = 1e9
  TEL.qpn = TEL.qpn + 1
 end
end
function H.peek_stop(cmd, space)
 if not CFG.mv_ps or not CFG.rg_en or space or ST.in_cd or CACHE.air or ST.slow then return end
 local thr = C.ps_dmg[CACHE.wc]
 if not thr then return end
 local fm = tonumber(cmd.forwardmove) or 0
 local sm = tonumber(cmd.sidemove) or 0
 if math.abs(fm) < 5 and math.abs(sm) < 5 then return end
 if bit.band(cmd.buttons or 0, C.in_jump) ~= 0 then return end
 local now = globals.realtime()
 if now < ST.ps_until then cmd.forwardmove = 0; cmd.sidemove = 0; return end
 if now < (ST.edge_until or 0) and CACHE.spd >= 120 and not CACHE.any_vis then
  ST.edge_until, ST.ps_until = 0, now + 0.032
  TEL.pst = TEL.pst + 1
  cmd.forwardmove, cmd.sidemove = 0, 0
 end
end
client.set_event_callback('setup_command', function(cmd)
 if ST.standby then return end
 ST.cmd_at = globals.realtime()
 ST.use_held = (C.in_use ~= nil and cmd.buttons ~= nil and bit.band(cmd.buttons, C.in_use) ~= 0)
  or (client.key_state('E') == true)
end)
function H.reset_scope()
 ST.release_fov = nil
 ST.scope, ST.scope_ev, ST.zoom_fov, ST.base_fov = false, false, nil, nil
 ST.scope_until, ST.zoom_until, ST.close_until, ST.close_wc = -10, -10, -10, nil
end
function H.reset_motion()
 H.reset_scope()
 ST.cam_prev, ST.view_at, ST.cmd_at, ST.camera_short = nil, -10, -10, false
 ST.aim_slot, ST.aim_at, ST.push_until, ST.pen_until = nil, -10, -10, -10
 ST.threat, ST.threat_at, ST.focus_slot, ST.focus_at = nil, -10, nil, -10
 ST.recover_until, ST.ready_until, ST.fire_times, ST.cover_at = -10, -10, {}, -10
 ST.fs_slot, ST.fs, ST.fs_at, CACHE.guard = nil, 0, 0, nil
 ST.predict_until = -10
 ST.edge_until, ST.ps_until, ST.last_bt = 0, 0, false
 CACHE.best_slot, CACHE.knife_yaw, CACHE.air, CACHE.duck = nil, nil, false, false
 CACHE.px, CACHE.org, CACHE.vt = nil, nil, 0
 CACHE.visible_slot, CACHE.local_at, CACHE.local_state, CACHE.self_at, CACHE.probe_at = nil, nil, nil, nil, nil
 CACHE.spd, CACHE.pspd, CACHE.vx, CACHE.vy, CACHE.vz = 0, 0, 0, 0, 0
 CACHE.sample_at, CACHE.nslot, CACHE.neye, CACHE.ndst = -1, nil, nil, 99999
 CACHE.any_wb, CACHE.any_vis, CACHE.best_wb, CACHE.blocked = false, false, 0, false
 CACHE.en, CACHE.focus, CACHE.hp, CACHE.knife_yaw = {}, 99999, 100, nil
end
client.set_event_callback('player_scope', function(e)
 if type(e) == 'table' and e.slot == entity.get_local_player() then
  ST.scope_ev = (tonumber(e.zoom) or 0) > 0 or e.zoom == true
  ST.scope = ST.scope_ev
  ST.scope_until = ST.scope_ev and globals.realtime() + 0.18 or -10
 end
end)
client.set_event_callback('weapon_switch', function(e)
 if ST.standby then return end
 if e.slot == entity.get_local_player() then
  ST.ps_t = 0; ST.in_cd = false
  H.reset_scope()
  CACHE.any_wb, CACHE.best_wb, CACHE.best_slot, CACHE.probe_at = false, 0, nil, nil
  CACHE.focus = CACHE.any_vis and CACHE.focus or CACHE.ndst
  CACHE.wid = e.weaponId or -1
  H.refresh_wep()
 end
end)
client.set_event_callback('player_spawn', function(e)
 if ST.standby then return end
 if e.slot == entity.get_local_player() then
  H.reset_motion(); ST.ps_t = 0; ST.in_cd = false; ST.manual = 0; ST.tp_cur_d = CFG.tp_on and CFG.tp_dst or 0
  ST.qp_org = nil; ST.qp_ret = false; ST.ps_until = 0
  ST.move_check_at = 0
  H.refresh_wep()
 elseif e.slot then
  CACHE.en[e.slot] = nil
  local sp = RES.players[e.slot]
  if sp then H.res_save_traits(e.slot, sp) end
  RES.players[e.slot] = nil
 end
end)
function H.clear_player(e)
 local slot = e and e.slot
 if not slot then return end
 RES.players[slot], RES.traits[slot], CACHE.en[slot] = nil, nil, nil
 ST.ab_time[slot], ST.ab_flip[slot], ST.thr_k[slot] = nil, nil, nil
 ST.fire_times[slot] = nil
 if ST.threat == slot then ST.threat = nil end
 if ST.focus_slot == slot then ST.focus_slot = nil end
 if ST.aim_slot == slot then ST.aim_slot = nil end
 if CACHE.visible_slot == slot then CACHE.visible_slot = nil end
 if CACHE.guard == slot then CACHE.guard = nil end
 for cmd, p in pairs(RES.pending) do if p.slot == slot then RES.pending[cmd] = nil end end
 for i = #RES.q, 1, -1 do if RES.q[i].e.victim == slot then table.remove(RES.q, i) end end
end
client.set_event_callback('player_connect', H.clear_player)
client.set_event_callback('player_disconnect', H.clear_player)
client.set_event_callback('bomb_planted', function(e)
 local ct = globals.curtime()
 ST.bomb.planted = true; ST.bomb.def = false
 local b = type(e) == 'table' and e.bomb or nil
 local tl = type(b) == 'table' and tonumber(b.timeLeft or b.timer or b.remaining) or nil
 local ex = type(b) == 'table' and tonumber(b.explodeTime or b.explodeAt) or nil
 ST.bomb.exp = (ex and ex > ct) and ex or (ct + ((tl and tl > 0 and tl <= 90) and tl or 40))
 ST.bomb.tot = math.max(1, ST.bomb.exp - ct)
 ST.bomb.site = type(b) == 'table' and (b.site or b.Site) or nil
end)
client.set_event_callback('bomb_begindefuse', function(e)
 local ent = (type(e) == 'table' and e.slot) and entity.get(e.slot) or nil
 local kit = type(ent) == 'table' and ((ent.defuser or ent.hasDefuser or ent.kit) == true)
 ST.bomb.def = true
 ST.bomb.def_end = globals.curtime() + (kit and 5 or 10)
end)
client.set_event_callback('bomb_abortdefuse', function() ST.bomb.def = false end)
client.set_event_callback('bomb_defused', function() ST.bomb.planted = false; ST.bomb.def = false end)
client.set_event_callback('bomb_exploded', function() ST.bomb.planted = false; ST.bomb.def = false end)
function H.sample_enemy(slot, eye, now)
 local ec = CACHE.en[slot]
 local org, hp, duck, wid
 if entity.get_prop then
  local x, y, z = entity.get_origin(slot)
  if x then
   org = vector.new(x, y, z)
   hp = entity.get_prop(slot, 'health')
   duck = entity.get_prop(slot, 'duck')
   wid = entity.get_prop(slot, 'weaponId')
  end
 end
 if not org or not hp then
  local e = entity.get(slot)
  if e then org, hp, duck, wid = e.origin, e.health, e.duck, e.weaponId end
 end
 if not org and ec and ec.target_org and now - ec.target_at <= 0.09 then
  org, hp, wid = ec.target_org, ec.hp, ec.wid
 end
 if not org or (hp or 0) <= 0 then CACHE.en[slot] = nil; return end
 if not ec then
  ec = {wb_at = -10, wb_dmg = 0, vis_at = -10}
  CACHE.en[slot] = ec
 end
 if ec.wid ~= wid or not ec.known then
  local w = entity.get_weapon(slot)
  local wc = H.classify(w and (w.name or w.Name or w.model), wid)
  ec.known, ec.wid = w ~= nil or wid ~= nil, wid
  ec.awp, ec.auto, ec.scout, ec.knife = wc == 'awp', wc == 'auto', wc == 'scout', H.is_knife_wep(w)
 end
 local dk = type(duck) == 'number' and utils.clamp(duck, 0, 1) or (duck and 1 or 0)
 ec.hp, ec.org, ec.at = hp, org, now
 ec.eye = org + vector.new(0, 62 - 16 * dk, 0)
 ec.chest = org + vector.new(0, 41 - 10 * dk, 0)
 ec.dist = (org - CACHE.org).Magnitude
 if eye and ec.dist < 8100 then
  local vis = H.clear_path(eye, ec.eye)
  ec.head_visible = vis == true
  if vis == false then vis = H.clear_path(eye, ec.chest) end
  if vis ~= nil then
   if vis and (not ec.vis or now - ec.vis_at > 0.14) then ec.exposed = now end
   ec.vis, ec.vis_at = vis, now
   if vis then ec.wb_dmg, ec.wb_at, ec.zeros, ec.wb_org = 0, -10, 0, nil end
  end
 end
end
function H.bullet(slot, eye, point)
 if os.clock() > ST.scan_end or not H.pose_take(1) then return nil end
 local ok, hit = pcall(client.trace_bullet, slot, eye, point)
 if not ok then return nil end
 if type(hit) ~= 'table' then return 0 end
 return tonumber(hit.damage) or 0, hit.group
end
function H.wall_probe(ec, slot, eye, now, priority)
 local head, chest, pelvis = ec.eye, ec.chest, nil
 if priority and not ST.slow and (not ec.zeros or ec.zeros < 2) and H.pose_take(1) then
  local ok, boxes = pcall(entity.get_hitboxes, slot)
  if ok and type(boxes) == 'table' then
   for i = 1, #boxes do
    local bx = boxes[i]
    local group = H.ngrp(bx.group or bx.name)
    if bx.origin then
     if group == 'head' then head = bx.origin
     elseif group == 'chest' then chest = bx.origin
     elseif group == 'stomach' then pelvis = bx.origin end
    end
   end
  end
 end
 if priority and ec.low and not pelvis then pelvis = ec.chest - vector.new(0, 9, 0) end
 local d, zone = H.bullet(slot, eye, head)
 if not d then return end
 local mode = 'head'
 local need = CFG.rg_md and CFG.rg_mdv or math.min(ec.hp, CACHE.wc == 'auto' and 18 or 28)
 if d < need then
  local lower = pelvis and ec.low
  local b, g = H.bullet(slot, eye, lower and pelvis or chest)
  if not b and d == 0 then return end
  if b and b > d then d, zone, mode = b, g, lower and 'pelvis' or 'chest' end
  if priority and pelvis and d < need and not ST.slow and (ec.zeros or 0) < 2 then
   b, g = H.bullet(slot, eye, lower and chest or pelvis)
   if b and b > d then d, zone, mode = b, g, lower and 'chest' or 'pelvis' end
  end
 end
 if d > 0 and zone then
  local actual = H.ngrp(zone)
  if actual == 'head' or actual == 'chest' then mode = actual
  elseif actual == 'stomach' then mode = 'pelvis' end
 end
 if priority and d < need and ec.dist > 1 then
  local point = ec.low and chest or head
  local dx, dz = point.X - eye.X, point.Z - eye.Z
  local scale = (ec.low and 4 or 2.4) / math.max(1, math.sqrt(dx * dx + dz * dz))
  local side = vector.new(-dz * scale, 0, dx * scale)
  if ST.slow and ec.reverse then side = side * -1 end
  local left = H.bullet(slot, eye, point + side)
  if not left and d == 0 then return end
  if left and left > d then d, mode = left, 'edge' end
  if d < need and not ST.slow then
   local right = H.bullet(slot, eye, point - side)
   if not right and d == 0 then return end
   if right and right > d then d, mode = right, 'edge' end
  end
  ec.low = not ec.low
  if not ec.low then ec.reverse = not ec.reverse end
 end
 ec.wb_dmg, ec.wb_at, ec.wb_id, ec.wb_mode = d, now, CACHE.wid, mode
 ec.wb_org, ec.wb_eye = ec.org, eye
 ec.wb_head = ec.eye
 ec.zeros = d > 0 and 0 or math.min((ec.zeros or 0) + 1, 4)
 TEL.probes = TEL.probes + 1
 if d > 0 then TEL.positive = TEL.positive + 1 end
 if mode == 'edge' then TEL.edges = TEL.edges + 1 end
end
function H.fresh(ec, now)
 return ec and now - ec.vis_at <= (ec.vis and 0.135 or 0.09)
end
function H.penetrable(ec, now)
 return ec and not ec.vis and ec.wb_dmg >= math.min(6, ec.hp) and ec.wb_id == CACHE.wid and now - ec.wb_at <= 0.32
end
function H.wall_score(ec, slot, now)
 local score = math.min(130, ec.wb_dmg) * 20
 if slot == ST.aim_slot and now - ST.aim_at < 0.12 then score = score + 650 end
 if slot == ST.threat and now - ST.threat_at < 0.62 then score = score + 1250 end
 if ec.wb_dmg >= ec.hp then score = score + 3000 end
 return score
end
function H.scan(now, eye)
 local slots = entity.get_players(true)
 local count = #slots
 TEL.scans = TEL.scans + 1
 local aim = now - ST.aim_at < 0.12 and ST.aim_slot or nil
 local threat = now - ST.threat_at < 0.62 and ST.threat or nil
 local focus = now - ST.focus_at < 0.15 and ST.focus_slot or nil
 if not CACHE.en[aim] then aim = nil end
 if count == 0 and aim then slots = {aim}; count = 1 end
 local limit = ST.slow and 3 or 4
 local used = 0
 if aim and CACHE.en[aim] then
  H.sample_enemy(aim, eye, now)
  used = 1
 end
 local last = threat ~= aim and CACHE.en[threat] and threat or CACHE.visible_slot
 if not last then last = CACHE.best_slot or focus end
 if not CACHE.en[last] then last = nil end
 if last and last ~= aim and CACHE.en[last] then
  H.sample_enemy(last, eye, now)
  used = used + 1
 end
 for i = 1, count do
  if used >= limit then break end
  CACHE.cursor = CACHE.cursor % count + 1
  local slot = slots[CACHE.cursor]
  if slot ~= aim and slot ~= last then
   H.sample_enemy(slot, eye, now)
   used = used + 1
  end
 end
 local seen, visible = 0, nil
 local nearest, knife, pick, pick_score, sync_slot = nil, nil, nil, -1, nil
 local nd, kd, vd, wd, best = 99999, 270, 99999, 99999, 0
 local best_slot, best_score, special = nil, -1, false
 for i = 1, count do
  local slot = slots[i]
  local ec = CACHE.en[slot]
  if ec and now - ec.at <= 0.45 then
   local d = ec.dist
   if d < nd then nd, nearest = d, slot end
   if ec.knife and d < kd and CACHE.org and math.abs(ec.org.Y - CACHE.org.Y) <= 135 then
    kd, knife = d, math.deg(math.atan2(CACHE.org.X - ec.org.X, CACHE.org.Z - ec.org.Z))
   end
   if H.fresh(ec, now) then
    seen = seen + 1
    if ec.vis then
     if d < vd then vd, visible = d, slot end
    elseif CFG.rg_en and CFG.rg_wb and eye and d < 8100 then
     local important = slot == aim or slot == threat or slot == focus
     local radius = important and 4 or 9
     if ec.wb_id ~= CACHE.wid or ec.wb_org and ((ec.eye - ec.wb_head).Magnitude >= radius or (eye - ec.wb_eye).Magnitude >= radius) then
      ec.wb_dmg, ec.wb_at, ec.wb_org, ec.zeros = 0, -10, nil, 0
     end
     local age = now - ec.wb_at
     local zeros = ec.zeros or 0
     local interval = important and 0.083 or 0.24
     if zeros >= 2 then
      interval = slot == threat and 0.115 or (important and 0.16 or 0.62)
      if age < interval and ec.at == now then TEL.saved = TEL.saved + 1 end
     end
     local ready = age >= interval
     local score = math.min(age, 1.65) + 60 / (d + 150)
     if slot == aim then score = score + 1.15 end
     if slot == threat then score = score + 1.45 end
     if slot == focus then score = score + 0.55 end
     if ready and score > pick_score then pick, pick_score, special = slot, score, important end
    end
   end
   local p = RES.players[slot]
   if p and p.active_at and (not sync_slot or p.hsrv < RES.players[sync_slot].hsrv) then sync_slot = slot end
  end
 end
 if sync_slot and os.clock() < ST.scan_end and not ST.in_cd and not pick then
  local p = RES.players[sync_slot]
  if now - p.active_at > 20 then H.res_save_traits(sync_slot, p); RES.players[sync_slot] = nil
  elseif now >= (CACHE.sync_at or 0) then
   CACHE.sync_at = now + (ST.slow and 0.16 or 0.09)
   H.res_sync(p, sync_slot, 6)
  end
 end
 if pick and os.clock() < ST.scan_end and ST.learn_frame ~= ST.rf and (not ST.in_cd or now + (special and 0.2 or 0.1) >= ST.ps_t) and (vd == 99999 or special) and now >= (CACHE.probe_at or 0) then
  CACHE.probe_at = now + (ST.slow and 0.06 or (special and 0.038 or 0.055))
  H.wall_probe(CACHE.en[pick], pick, eye, now, special or (count <= 3 and vd == 99999))
 end
 for i = 1, count do
  local slot = slots[i]
  local ec = CACHE.en[slot]
  if H.fresh(ec, now) and H.penetrable(ec, now) then
   local score = H.wall_score(ec, slot, now)
   if score > best_score then
    best_slot, best_score, best, wd = slot, score, ec.wb_dmg, ec.dist
   end
  end
 end
 CACHE.focus = vd < 99999 and vd or (wd < 99999 and wd or nd)
 CACHE.best_slot = best_slot
 CACHE.nslot, CACHE.ndst = nearest, nd
 CACHE.neye = nearest and CACHE.en[nearest].eye or nil
 CACHE.any_vis, CACHE.any_wb, CACHE.best_wb, CACHE.knife_yaw = vd < 99999, wd < 99999, best, knife
 CACHE.visible_slot, CACHE.blocked = visible, seen > 0 and not CACHE.any_vis
 local danger = threat and CACHE.en[threat]
 CACHE.guard = danger and now - danger.at < 0.12 and threat or visible or best_slot or nearest
 if threat and danger or aim and CACHE.en[aim] and CACHE.en[aim].dist < 1200 and (CACHE.en[aim].fov or 181) < 15 then
  ST.ready_until = now + 0.10
 end
 if CACHE.any_vis or CACHE.any_wb then ST.push_until = now + 0.16 end
 ST.edge_until = 0
 if os.clock() < ST.scan_end and CFG.mv_ps and CFG.rg_en and not ST.slow and not ST.in_cd and not CACHE.air
  and not CACHE.any_vis and nd < 2600 and CACHE.spd >= 120 and C.ps_dmg[CACHE.wc] then
  local ec = CACHE.en[nearest]
  if ec and ec.at == now and ec.vis == false and ec.vis_at == now then
   local dt = math.min(0.045, 16 / CACHE.spd)
   local future = eye + vector.new(CACHE.vx * dt, 0, CACHE.vz * dt)
   if H.clear_path(future, ec.eye) then
    local damage = H.bullet(nearest, future, ec.eye)
    if damage and damage >= math.min(C.ps_dmg[CACHE.wc], ec.hp) then
     ST.edge_until = now + 0.03
    end
   end
  end
 end
end
function H.local_state(now)
 if not CACHE.local_at or now - CACHE.local_at > 0.002 then
  CACHE.local_at, CACHE.local_state = now, entity.get_local_state()
 end
 return CACHE.local_state
end
function H.update_scan()
 if ST.standby or ST.menu_open then return end
 local now = globals.realtime()
 if now - CACHE.sample_at < (ST.slow and 0.025 or 0.014) then return end
 local lp = entity.get_local_player()
 if now - ST.view_at > 0.25 and now - ST.cmd_at > 0.15 and not (lp and entity.is_alive(lp)) then return end
 local started = os.clock()
 ST.scan_end = started + (ST.slow and 0.0016 or 0.0024)
 local ex, ey, ez = entity.get_eye_position()
 local eye = ex and vector.new(ex, ey, ez) or nil
 CACHE.sample_at, CACHE.srv = now, globals.server_tick() or CACHE.srv
 CACHE.ping = math.floor((client.latency() or 0) * 1000 + 0.5)
 if lp and now >= (CACHE.self_at or 0) then
  CACHE.self_at = now + 0.16
  local me = entity.get(lp)
  if me then
   CACHE.hp = me.health or 100
   CACHE.duck = (type(me.duck) == 'number' and me.duck > 0.3) or me.duck == true
   if me.weaponId and me.weaponId ~= CACHE.wid then H.refresh_wep() end
  end
 end
 local ls = H.local_state(now)
 local mv = ls and ls.move
 local org = mv and mv.origin
 local vel = mv and mv.velocity
 if not org and lp then
  local ox, oy, oz = entity.get_origin(lp)
  if ox then org = vector.new(ox, oy, oz) end
 end
 if not org and not eye then CACHE.sample_at = -1; return end
 if not eye then eye = org + vector.new(0, CACHE.duck and 46 or 62, 0) end
 if not org then org = eye - vector.new(0, CACHE.duck and 46 or 62, 0) end
 CACHE.org = org
 CACHE.air = (mv and mv.onGround == false) or antiaim.get_condition() == 'in air'
 if mv and type(mv.duck) == 'number' then CACHE.duck = mv.duck > 0.3 end
 local dt = now - CACHE.vt
 if vel or not CACHE.px or dt >= 0.04 then
  local dx, dy, dz = 0, 0, 0
  if vel then
   dx, dy, dz = vel.X, vel.Y, vel.Z
  elseif CACHE.px and dt < 0.25 then
   dx, dy, dz = (org.X - CACHE.px) / dt, (org.Y - CACHE.py) / dt, (org.Z - CACHE.pz) / dt
  end
  CACHE.spd = math.sqrt(dx * dx + dz * dz)
  CACHE.vx, CACHE.vy, CACHE.vz = dx, dy, dz
  CACHE.pspd = math.max(CACHE.spd, CACHE.pspd * 0.75)
  CACHE.px, CACHE.py, CACHE.pz, CACHE.vt = org.X, org.Y, org.Z, now
 end
 H.scan(now, eye)
 local spent = os.clock() - started
 ST.scan_peak = math.max(ST.scan_peak, spent)
 if spent >= 0.0024 then ST.slow_until = now + 0.45 end
end
client.set_event_callback('net_update_end', function(...)
 local every = (H.opt.scan:get() and 0.25) or (H.opt.calc:get() and 0.1) or 0
 if every > 0 then
  local now = globals.realtime()
  if now < (ST.next_scan or 0) then return end
  ST.next_scan = now + every
 end
 H.update_scan(...)
end)
client.set_event_callback('override_view', function()
 if ST.standby then return end
 ST.view_at, ST.cam_seq = globals.realtime(), ST.cam_seq + 1
end)
client.set_event_callback('resolve', function(t)
 if ST.standby or not CFG.res_en or type(t) ~= 'table' or not t.slot then return nil end
 local forced = UI.res_side:get()
 if forced > 1 and type(t.yaw) == 'number' then
  local sign = forced == 2 and -1 or (forced == 3 and 1 or 0)
  return {foot = utils.normalize_yaw(t.yaw + sign * utils.clamp(tonumber(t.max_desync) or 58, 0, 58)), confident = true}
 end
 local now = globals.realtime()
 local p = RES.players[t.slot]
 if not p then
  p = H.res_new(t.slot)
  RES.players[t.slot] = p
 end
 local tk = tonumber(t.tick) or p.last_stk
 local srv = CACHE.srv
 local mk = math.floor(tk + 0.5)
 local sample = type(t.sample) == 'table' and t.sample or nil
 local snap = p.snaps[mk] or p.snaps[mk - 1] or p.snaps[mk + 1]
 if sample then
  local stk = tonumber(sample.tick) or mk
  local sc = (type(sample.resolverCond) == 'number' and sample.resolverCond >= 1 and sample.resolverCond <= 5) and math.floor(sample.resolverCond) or 2
  local smax = (type(sample.resolverMax) == 'number') and utils.clamp(sample.resolverMax, 10, 58) or p.max_d
  local sj = tonumber(sample.resolverJump) or 0
  local hj = (sample.resolverJitter == true) or (type(sample.resolverJitter) == 'number' and math.abs(sample.resolverJitter) > 0)
  local pkt = tonumber(sample.resolverPacket) or tonumber(sample.packetId)
  p.max_d = smax
  if sj ~= 0 then p.jsign = (sj > 0) and -1 or 1 end
  local cs = p.conds[sc]
  if not cs then cs = {pc = 0, ju = -1, lfp = nil, pp = nil, py = nil, ldy = 0, ljph = nil}; p.conds[sc] = cs end
  if stk > p.last_ptk then
   p.last_ptk = stk
   p.acond = sc
   if pkt ~= nil and pkt ~= cs.pp then
    cs.pc = cs.pc + 1; cs.pp = pkt
    local dy = (type(sample.yaw) == 'number' and type(sample.resolverPrevYaw) == 'number') and utils.normalize_yaw(sample.yaw - sample.resolverPrevYaw) or 0
    if hj then cs.ju = cs.pc + 10 end
    if math.abs(dy) > 14 then
     if (math.abs(cs.ldy) > 14 and dy * cs.ldy < 0) or (cs.lfp and cs.pc - cs.lfp <= 10) then cs.ju = cs.pc + 10 end
     cs.lfp = cs.pc; cs.ljph = (dy > 0) and 1 or 2; cs.ldy = dy
    elseif sj ~= 0 then cs.ljph = (sj > 0) and 1 or 2 end
   elseif hj then cs.ju = cs.pc + 10 end
  end
  local jon = hj or (cs.pc <= cs.ju)
  local sph = jon and ((sj ~= 0 and (sj > 0 and 1 or 2)) or cs.ljph or (pkt and (bit.band(pkt, 1) + 1)) or 1) or 1
  p.aph = sph
  local ex = p.snaps[stk]
  if not ex then
   p.sidx = (p.sidx % 48) + 1
   if p.sring[p.sidx] ~= nil then p.snaps[p.sring[p.sidx]] = nil end
   p.sring[p.sidx] = stk
   ex = {tick = stk}
   p.snaps[stk] = ex
  end
  ex.cond, ex.max, ex.yaw = sc, smax, sample.yaw or t.yaw
  ex.myaw, ex.mat, ex.lby = sample.resolverMovingYaw, sample.resolverMovingAt, sample.lby
  ex.jon, ex.ph = jon, sph
  if stk > p.last_stk then p.last_stk = stk end
  snap = ex
 end
 local cond = (snap and snap.cond) or (sample and sample.resolverCond) or p.acond
 local ph = (snap and snap.ph) or (cond == p.acond and p.aph or 1)
 local b = H.res_bkt(p, cond, ph)
 if b.step ~= 0 and b.locked == 0 and (now - b.mat) > 8.0 then
  b.step = 0; b.slock = false; b.skip_d = nil; b.ep = b.ep + 1
 end
 if b.locked ~= 0 and (now - b.lat) > (((b.lhits or 1) >= 2) and UI.res_mem:get() or UI.res_mem:get() * 0.55) then
  b.locked = 0; b.step = 0; b.slock = false; b.skip_d = nil; b.pre_s = nil; b.pre_tk = nil; b.ep = b.ep + 1
 end
 local stk = tk
 if b.locked ~= 0 and stk > (b.ltk or -1) then
  local bc
  if p.bsrv == srv then bc = p.bval
  else bc = H.res_bullets(t.slot, (srv >= 0) and srv or nil); p.bsrv = srv; p.bval = bc end
  if bc > (b.lbul or 0) then
   local prev = b.lbul or 0
   b.ab_at = now; b.lbul = bc
   local pl = b.locked
   local lo, hi = b.lsrv or b.ltk, srv
   if lo >= 0 and hi - lo <= 256 then
    for i = 1, 8 do
     if hi - lo <= 1 then break end
     local mid = math.floor((lo + hi) * 0.5)
     if H.res_bullets(t.slot, mid) > prev then hi = mid else lo = mid end
    end
   end
   local abtk = hi - 1
   b.ab_prev = pl; b.ab_tk = abtk
   b.locked = 0; b.lat = -10; b.mat = now
   if p.has_ab and C.rpair[pl] then b.pre_s = pl; b.pre_tk = abtk; b.step = C.rpair[pl] end
   b.ep = b.ep + 1
  end
 end
 local ce = p.memo[mk]
 if ce and ce.srv == srv and ce.bk == b.key and ce.ep == b.ep
  and ce.y == t.yaw and ce.fy == t.foot_yaw and ce.md == t.max_desync then
  p.astep = ce.st; p.asign = ce.sg; p.amode = ce.md_s
  return ce.out or nil
 end
 local step = (b.locked ~= 0) and b.locked or b.step
 if b.pre_s and b.pre_tk and stk <= b.pre_tk then step = b.pre_s end
 local use_sign = b.sign
 local out, ustep, mstr = false, 0, 'auto'
 if type(t.yaw) == 'number' then
  if resolver.trusts_public(t.slot, t.tick) then
   if type(t.foot_yaw) == 'number' then out = {foot = t.foot_yaw, confident = true}; mstr = 'pub' end
  elseif not resolver.fired_at(t.slot, t.tick) then
   local md = utils.clamp(tonumber(t.max_desync) or (snap and snap.max) or p.max_d, 0, 58)
   local pmode = nil
   if UI.res_guess:get() and step == 0 and md >= 14 then
    step, use_sign, pmode = H.res_proactive(p, t.slot, t.tick, t.yaw, md, cond, ph, sample, snap, now)
   end
   if step ~= 0 and md >= 8 then
    ustep = step
    local foot = utils.normalize_yaw(t.yaw + use_sign * (C.rmult[step] or 0) * md)
    local conf = (b.locked == step and b.locked > 0 and (b.lstr or 0) == 0)
    out = {foot = foot, confident = conf}
    mstr = conf and 'lock' or (pmode or ('bf' .. step))
   end
  end
 end
 p.astep = ustep; p.asign = use_sign; p.amode = mstr
 if not ce then
  p.midx = (p.midx % 64) + 1
  if p.mring[p.midx] ~= nil then p.memo[p.mring[p.midx]] = nil end
  p.mring[p.midx] = mk
 end
 ce = ce or {}
 ce.srv, ce.bk, ce.ep = srv, b.key, b.ep
 ce.y, ce.fy, ce.md = t.yaw, t.foot_yaw, t.max_desync
 ce.st, ce.sg, ce.md_s, ce.out = ustep, use_sign, mstr, out
 ce.cond, ce.ph = cond, ph
 p.memo[mk] = ce
 return out or nil
end)
function H.region(v)
 if v == nil then return 0 end
 if v == 1 or v == '1' then return 1 end
 if v == 2 or v == 3 or v == '2' or v == '3' then return 2 end
 if v == 6 or v == '6' then return 3 end
 if type(v) ~= 'string' then return 0 end
 local region = C.regions[v]
 if region then return region end
 local g = H.ngrp(v)
 region = (g == 'head') and 1 or ((g == 'chest' or g == 'stomach' or g == 'body') and 2 or 3)
 C.regions[v] = region
 return region
end
client.set_event_callback('rage_config', function(c)
 if ST.standby then return end
 ST.scan_at = globals.realtime()
 ST.aim_fov = 181
 CACHE.srv = globals.server_tick() or CACHE.srv
 local wc = c.weaponId and (CACHE.wcid[c.weaponId] or C.wid_map[c.weaponId]) or CACHE.wc
 CACHE.wc_scan = wc
 local recent = ST.scan_at - CACHE.sample_at < 0.14
 local dist = recent and CACHE.focus or 99999
 ST.clutch = CFG.rg_cl and CACHE.hp > 0 and CACHE.hp <= 40
 ST.wb_mode = CFG.rg_wb and recent and CACHE.blocked
end)
client.set_event_callback('rage_target', function(t)
 if ST.standby or not CFG.rg_en then return end
 local hp = math.max(t.health or 100, 1)
 local ec = CACHE.en[t.slot]
 local now = ST.scan_at or globals.realtime()
 if not ec then
  ec = {vis_at = -10, at = -10, wb_at = -10, wb_dmg = 0, dist = 99999}
  CACHE.en[t.slot] = ec
 end
 ec.fov = t.fov
 if t.fov and t.fov < ST.aim_fov then
  ST.aim_slot, ST.aim_at, ST.aim_fov = t.slot, now, t.fov
 end
 if t.origin then
  ec.target_org, ec.target_at = t.origin, now
  if ec.org and now - ec.vis_at <= 0.135 and (t.origin - ec.org).Magnitude >= (ec.vis and 14 or 4) then
   ec.vis_at, ec.wb_at, ec.wb_dmg, ec.zeros = -10, -10, 0, 0
  end
 end
 local boost = (100 - math.min(hp, 100)) * 9
 if ec then
  ec.hp = hp
  if H.fresh(ec, now) then
   if ec.vis then
    t.priority = true
    boost = boost + 32000
   elseif CFG.rg_wb and H.penetrable(ec, now) then
    t.priority = not CACHE.any_vis
    boost = boost + 14000 + H.wall_score(ec, t.slot, now) + (t.slot == CACHE.best_slot and 2600 or 0)
   else
    t.priority = false
    boost = boost - 6500
    if CFG.rg_bp and CFG.rg_wb and now < ST.pen_until and now >= ST.recover_until
     and (CACHE.any_vis or CACHE.any_wb) and (ec.zeros or 0) >= 2
     and ec.wb_id == CACHE.wid and now - ec.wb_at < 0.14 and ec.wb_dmg == 0 and now - ec.vis_at < 0.045
     and t.fov and t.fov > 30 and t.slot ~= ST.aim_slot and t.slot ~= ST.threat
     and t.slot ~= ST.focus_slot and t.slot ~= CACHE.guard and t.origin and ec.wb_org
     and (t.origin - ec.wb_org).Magnitude < 3 and now - (ec.firing_at or -10) > 0.16
     and not (CFG.rg_os and resolver.fired_at(t.slot, CACHE.srv)) then
     t.skip = true
     TEL.pruned = TEL.pruned + 1
     return
    end
   end
  end
  if CFG.rg_thr and (ec.awp or ec.auto) then boost = boost + 650 end
  if ec.dist < 420 then boost = boost + (450 - ec.dist) * 6 end
 end
 if CFG.rg_thr then
  boost = boost + math.min(ST.thr_k[t.slot] or 0, 5) * 350
  if t.slot == ST.threat and now - ST.threat_at < 0.62 then boost = boost + 1800 end
 end
 if ST.clutch and t.fov then boost = boost + math.max(0, 180 - t.fov) * 4 end
 t.score = (t.score or 0) + boost
end)
client.set_event_callback('rage_record', function(r)
 if ST.standby or not CFG.rg_en then return end
 if CFG.rg_os and r.tick and resolver.fired_at(r.slot, r.tick) then
  r.score = (r.score or 0) + 14500
  return
 end
 local bt = r.backtrack
 local srv = CACHE.srv
 local tk = tonumber(r.tick)
 local age = (tk and srv and srv > 0) and math.max(0, srv - tk) or 0
 if r.extrapolated == true then
  r.score = (r.score or 0) + 3600
  return
 end
 if type(bt) == 'number' and bt > 0 and age <= 3 then
  r.score = (r.score or 0) + 4800
  return
 end
 if not CFG.rg_bp then return end
 if bt ~= true and not (type(bt) == 'number' and bt > 0) then return end
 local max_age = CACHE.ping > 215 and 5 or (CACHE.ping > 140 and 7 or 11)
 local ec = CACHE.en[r.slot]
 local hidden = H.fresh(ec, ST.scan_at or globals.realtime()) and ec.vis == false
 if age > max_age or (hidden and age > 3 and ST.scan_at >= ST.recover_until) then
  r.skip = true
  TEL.bt_drop = TEL.bt_drop + 1
 elseif CACHE.ping > 140 and age > 3 and ec and ec.vis then
  r.score = (r.score or 0) - (age - 2) * (ST.scan_at < ST.predict_until and 750 or 210)
 end
end)
client.set_event_callback('rage_point', function(p)
 if ST.standby or not CFG.rg_en then return end
 local group = C.regions[p.group] or H.region(p.group)
 local hitbox = group == 1 and 1 or C.regions[p.hitbox] or H.region(p.hitbox)
 local head = (group == 1 or hitbox == 1) and group ~= 3
 local body = not head and (group == 2 or hitbox == 2)
 local ec = CACHE.en[p.slot]
 local rp = CFG.res_en and RES.players[p.slot]
 local cautious = rp and rp.total_misses >= 2 and ST.scan_at - (rp.missed_at or -10) < 3
 local hp = ec and ec.hp or 100
 local dmg = p.damage or 0
 local wc = CACHE.wc_scan
 local scout = wc == 'scout'
 local override = CFG.rg_bm or CFG.rg_md
 if not override and not ST.wb_mode and ST.visible_floor and dmg < hp and dmg < ST.visible_floor
  and not H.penetrable(ec, ST.scan_at) then
  p.skip = true
  return
 end
 if scout and CFG.rg_s1t and not head and dmg < hp and hp > 92 and not override and not cautious then
  local fresh_vis = ec and H.fresh(ec, ST.scan_at or globals.realtime()) and ec.vis
  local head_blocked = fresh_vis and ec.head_visible == false and CACHE.spd <= 26
  if not ST.wb_mode and not head_blocked then
   p.skip = true
   return
  end
 end
 local bonus = 0
 local center = p.center == true
 local finisher = dmg >= hp
 local close = ec and ec.dist < 480 and H.fresh(ec, ST.scan_at)
 if body and ((CFG.rg_lb and finisher) or (scout and (override or hp <= 92))) then
  bonus = finisher and (hp <= 92 and 24500 or 17500) or 9800
 elseif CFG.rg_hp and not override then
  if head then
   local clean = ec and ec.head_visible and H.fresh(ec, ST.scan_at)
   if scout and hp > 92 then bonus = p.safe and 38000 or 32000
   elseif clean and hp > 90 and finisher and p.safe then bonus = 24000
   elseif clean and hp > 90 and wc == 'auto' and finisher then bonus = 21000
   elseif finisher and wc ~= 'awp' and hp > 90 then bonus = 16500
   else bonus = p.safe and 12500 or 9800 end
  elseif not head and dmg < hp and hp > 90 then
   bonus = scout and -9200 or -4600
  end
 end
 if center then bonus = bonus + ((ST.hc_b[wc] or 0) > 0 and 1650 or 850) end
 if center and (wc == 'deagle' or wc == 'auto') and CFG.rg_sg and ec and ec.dist > 820 and ec.dist < 99999 then
  bonus = bonus + (p.safe and 3200 or 1900)
 end
 if cautious and not override then
  if p.safe then
   local fallback = (wc == 'scout' or wc == 'awp') and not finisher
   bonus = bonus + (body and not fallback and 24000 or 16500)
  elseif body and center and close and (wc ~= 'scout' and wc ~= 'awp' or finisher) then
   bonus = bonus + (finisher and 17000 or 13400)
  elseif head then bonus = bonus - (finisher and 4600 or 6800) end
 end
 if center and ST.scan_at < ST.predict_until then bonus = bonus + 1600 end
 if ST.wb_mode and center and not override and p.slot == CACHE.best_slot and ec and ec.wb_mode ~= 'edge' and H.penetrable(ec, ST.scan_at)
  and (ec.wb_mode == 'head' and head or ec.wb_mode ~= 'head' and body) then
  bonus = bonus + (finisher and 2400 or 900)
 end
 if bonus ~= 0 then p.score = (p.score or 0) + bonus end
end)
client.set_event_callback('rage_point', function(p)
 if ST.standby then return end
 local record = RES.players[p.slot]
 local misses = 0
 if record and record.missed_at and globals.realtime() - record.missed_at <= UI.res_reset:get() then
  misses = record.total_misses
 end
 local enemy = CACHE.en[p.slot]
 local body_after, safe_after = UI.res_body:get(), UI.res_safe:get()
 local low_health = enemy and enemy.hp and enemy.hp < UI.res_hp:get()
 local score = 0
 if low_health or (body_after > 0 and misses >= body_after) then
  local group = C.regions[p.group] or H.region(p.group)
  score = group == 1 and -30000 or (group == 2 and 40000 or 0)
 end
 if safe_after > 0 and misses >= safe_after and p.safe then score = score + 20000 end
 if score ~= 0 then p.score = (p.score or 0) + score end
end)
client.set_event_callback('rage_fire', function(s)
 if ST.standby or not CFG.rg_en then return end
 local dist = (s.point and CACHE.org) and (s.point - CACHE.org).Magnitude or CACHE.ndst
 local hc = tonumber(s.hitchance) or 0
 local req = tonumber(s.required_hitchance) or 0
 local now = globals.realtime()
 local ec = CACHE.en[s.slot]
 if CFG.rg_vt and (ST.hc_b[CACHE.wc_scan] or 0) > 0 and not CFG.rg_md and not CACHE.air and dist > 450 and CACHE.spd > 140
  and ec and (s.damage or 0) < ec.hp and req > 0 and hc <= req and now - (ST.veto_at or -1) > 0.22 then
  ST.veto_at = now
  s.skip = true
  TEL.vt = TEL.vt + 1
  return
 end
 local aim_grp = s.hitbox and H.ngrp(s.hitbox) or nil
 local bt_on = (type(s.backtrack) == 'number' and s.backtrack > 0) or (s.backtrack == true)
 ST.last_fire = {slot = s.slot, aim = aim_grp, hc = hc, dst = dist, bt = bt_on, at = now}
 if s.cmdNumber then
  TEL.pend[s.cmdNumber] = {
   wep = CACHE.wname, wc = CACHE.wc_scan, hc = hc, spd = CACHE.spd,
   chk = ST.aa.c, dst = dist, at = now,
   aim = aim_grp, bt = bt_on,
  }
 end
end)
client.set_event_callback('aim_fire', function(e)
 if ST.standby then return end
 TEL.af = TEL.af + 1
 H.qp_fire()
 local now = globals.realtime()
 if e and e.target then ST.fire_times[e.target] = now end
 if CFG.aa_ps then
  ST.ps_t = now + (C.cd_dur[CACHE.wc] or 0.38)
 end
 if type(e) ~= 'table' or not e.cmdNumber then return end
 local lf = ST.last_fire
 local match_lf = lf and lf.slot == e.target and (now - lf.at) < 0.03
 local est_aim = match_lf and lf.aim or nil
 if not est_aim and tonumber(e.damage) then
  local edmg = tonumber(e.damage)
  if (CACHE.wc == 'scout' or CACHE.wc == 'auto') and edmg >= 145 then est_aim = 'head'
  elseif CACHE.wc == 'deagle' and edmg >= 105 then est_aim = 'head' end
 end
 if not TEL.pend[e.cmdNumber] then
  TEL.pend[e.cmdNumber] = {
   wep = CACHE.wname, wc = CACHE.wc, hc = tonumber(e.hitchance) or (match_lf and lf.hc) or 0,
   spd = CACHE.spd, chk = ST.aa.c, dst = (match_lf and lf.dst) or CACHE.ndst, at = now,
   aim = est_aim,
   bt = (type(e.backtrack) == 'number' and e.backtrack > 0) or (e.backtrack == true) or (match_lf and lf.bt) or false,
  }
 elseif not TEL.pend[e.cmdNumber].aim and est_aim then
  TEL.pend[e.cmdNumber].aim = est_aim
 end
 if not e.target or e.target <= 0 then return end
 TEL.pend[e.cmdNumber].target = e.target
 if not CFG.res_en then return end
 local p = RES.players[e.target] or H.res_new(e.target)
 RES.players[e.target] = p
 if p.missed_at and now - p.missed_at > UI.res_reset:get() then p.total_misses = 0 end
 local tk = tonumber(e.tick)
 local trusted = tk and (resolver.trusts_public(e.target, tk) or resolver.fired_at(e.target, tk))
 local mk = tk and math.floor(tk + 0.5) or nil
 if not trusted and mk and not p.snaps[mk] then
  local age = math.max(0, CACHE.srv - math.floor(tk))
  H.res_sync(p, e.target, math.min(24, math.max(6, age + 3)), age > 4)
 end
 local ce = e.custom and mk and p.memo[mk] or nil
 local snap = tk and H.res_snap(p, tk, 3)
 local saved
 if snap then
  saved = {tick = snap.tick, cond = snap.cond, ph = snap.ph, max = snap.max,
   yaw = snap.yaw, myaw = snap.myaw, mat = snap.mat, lby = snap.lby}
 end
 RES.pending[e.cmdNumber] = {
  slot = e.target, step = ce and ce.st or 0, sign = ce and ce.sg or p.asign,
  cond = ce and ce.cond or (snap and snap.cond) or p.acond,
  ph = ce and ce.ph or (snap and snap.ph) or p.aph,
  tick = tk, hsn = saved ~= nil or ce ~= nil, snap = saved, foot = e.foot,
  trusted = trusted, mode = ce and ce.md_s or (trusted and 'public' or 'auto'), at = now,
 }
end)
client.set_event_callback('aim_hit', function(e)
 if ST.standby or type(e) ~= 'table' or not e.cmdNumber then return end
 local pend = RES.pending[e.cmdNumber]
 if not pend then return end
 if pend.hit or not pend.slot then return end
 pend.hit = true
 local p = RES.players[pend.slot]
 if not p or pend.step <= 0 then return end
 local hb = H.ngrp(e.group)
 if hb ~= 'head' and hb ~= 'neck' then return end
 local b = H.res_bkt(p, pend.cond, pend.ph)
 if b.ltk == pend.tick then return end
 if (b.step == 0 and b.locked == 0) or b.step == pend.step or b.locked == pend.step or b.pre_s == pend.step then
  H.res_lock(p, b, pend.step, pend.sign, globals.realtime(), tonumber(pend.tick), H.res_bullets(pend.slot, globals.server_tick()))
 end
end)
function H.add_spread(ws, wc, spd, hc, chk, dst, bt)
 ws.sp = ws.sp + 1
 TEL.sp_n = TEL.sp_n + 1; TEL.sp_s = TEL.sp_s + spd; TEL.sp_h = TEL.sp_h + hc
 TEL.sp_c = TEL.sp_c + chk; TEL.sp_d = TEL.sp_d + dst
 if bt then TEL.sp_b = TEL.sp_b + 1 end
 if CFG.rg_sg then
  ST.hc_b[wc] = math.min(8, (ST.hc_b[wc] or 0) + 2)
  ST.hstr[wc] = 0
 end
end
client.set_event_callback('aim_miss', function(e)
 if ST.standby or type(e) ~= 'table' then return end
 local pend = e.cmdNumber and RES.pending[e.cmdNumber]
 local slot = e.target or e.slot or e.aimTarget
 if pend and (not slot or slot == 0) then slot = pend.slot end
 local why = C.rsn[tonumber(e.missReason) or 0] or e.reason
 if pend and pend.unclassified and type(why) == 'string' and #why > 0 then
  local reason = string.lower(why)
  local count = (TEL.mr.unclassified or 0) - 1
  TEL.mr.unclassified = count > 0 and count or nil
  H.inc(TEL.mr, reason)
  for i = #TEL.slog, 1, -1 do
   if TEL.slog[i] == pend.unclassified then
    TEL.slog[i] = string.gsub(TEL.slog[i], 'unclassified', function() return reason end, 1)
    break
   end
  end
  if reason == 'spread' and pend.metrics then H.add_spread(table.unpack(pend.metrics)) end
  pend.unclassified, pend.metrics = nil, nil
 end
 if pend then pend.reason = why or pend.reason end
 H.res_note_miss(slot, e.cmdNumber, e.reason, e.missReason, e.tick)
end)
client.set_event_callback('shot', function(e)
 if ST.standby then return end
 local lp = entity.get_local_player()
 if not lp then return end
 local flags = e.flags or 0
 local melee = bit.band(flags, 8) ~= 0
 local extra = (not melee) and (bit.band(flags, 32) ~= 0)
 local shooter = CACHE.en[e.shooter]
 if shooter and not melee then shooter.firing_at = globals.realtime() end
 if not melee and CFG.res_en and CFG.res_cv and e.victim and e.victim > 0 and e.victim ~= lp
  and (H.ngrp(e.group) == 'head' or H.ngrp(e.group) == 'neck') and entity.is_enemy(e.victim) then
  if #RES.q >= 6 then table.remove(RES.q, #RES.q) end
  local job = {e = e, me = lp, at = globals.realtime()}
  if e.shooter == lp then table.insert(RES.q, 1, job) else RES.q[#RES.q + 1] = job end
  if e.shooter == lp and not ST.menu_open then H.drain_learn() end
 end
 if e.shooter == lp then
  if not melee and not extra and CFG.aa_ps and not (e.cmdNumber and TEL.pend[e.cmdNumber]) then
   ST.ps_t = globals.realtime() + (C.cd_dur[CACHE.wc] or 0.38)
  end
  if not melee and not extra and not (e.cmdNumber and TEL.pend[e.cmdNumber]) then H.qp_fire() end
  local is_hit = (e.victim or 0) > 0 and (e.damage or 0) > 0
  if melee or extra then
   if is_hit then
    TEL.dmg = TEL.dmg + math.floor(e.damage)
    if e.killed then TEL.k = TEL.k + 1 end
   end
   return
  end
  if H.hit_ring:get() and is_hit and not e.killed and e.start and e.impact then
   local path = e.impact - e.start
   if path.Magnitude > 0.5 then
    pcall(renderer.effect, 'ring', e.impact - path.Unit * 0.6, {
     color = {255, 164, 213, 190}, width = 0.38, radius = 5,
     normal = path.Unit, life = 0.45, fade = 0.36,
    })
   end
  end
  local pend = e.cmdNumber and TEL.pend[e.cmdNumber] or nil
  if e.cmdNumber then TEL.pend[e.cmdNumber] = nil end
  local rpend = e.cmdNumber and RES.pending[e.cmdNumber] or nil
  local p_spd = pend and pend.spd or CACHE.spd
  local p_hc = pend and pend.hc or 0
  local p_chk = pend and pend.chk or ST.aa.c
  local p_dst = (e.start and e.impact) and (e.impact - e.start).Magnitude or (pend and pend.dst or CACHE.ndst)
  local p_wc = pend and pend.wc or CACHE.wc
  local p_wep = pend and pend.wep or CACHE.wname
  local p_bt = pend and pend.bt or false
  local p_aim = pend and pend.aim or nil
  if pend and pend.target then TEL.replies = TEL.replies + 1 end
  local target = e.aimTarget or 0
  if not is_hit and target <= 0 and pend and pend.target and globals.realtime() - pend.at < 2 then
   target = pend.target
   TEL.matched = TEL.matched + 1
  end
  local ws = H.wstat(p_wep)
  TEL.sh = TEL.sh + 1; ws.sh = ws.sh + 1
  if p_aim then
   TEL.aimed = TEL.aimed + 1
   if p_aim == 'head' then TEL.head_aim = TEL.head_aim + 1 end
  end
  if is_hit then
   local rp = RES.players[e.victim]
   local rmode = (rpend and rpend.mode) or (rp and rp.amode) or 'auto'
   if rp then rp.total_misses, rp.missed_at, rp.last_hit = 0, nil, rpend and rpend.at or globals.realtime() end
   H.rstat(rmode).h = H.rstat(rmode).h + 1
   ST.hstr[p_wc] = (ST.hstr[p_wc] or 0) + 1
   if ST.hstr[p_wc] >= 2 and (ST.hc_b[p_wc] or 0) > 0 then
    ST.hc_b[p_wc] = math.max(0, ST.hc_b[p_wc] - 2)
    ST.hstr[p_wc] = 0
   end
   local grp = H.ngrp(e.group)
   local dmg = math.floor(e.damage)
   TEL.h = TEL.h + 1; TEL.dmg = TEL.dmg + dmg
   TEL.ht_n = TEL.ht_n + 1; TEL.ht_s = TEL.ht_s + p_spd; TEL.ht_h = TEL.ht_h + p_hc
   TEL.ht_c = TEL.ht_c + p_chk; TEL.ht_d = TEL.ht_d + p_dst
   H.inc(TEL.hg, grp)
   ws.h = ws.h + 1; ws.d = ws.d + dmg
   if e.killed then TEL.k = TEL.k + 1; ws.k = ws.k + 1 end
   ST.hm_t = globals.realtime()
   ST.hm_hs = (grp == 'head')
   ST.hm_k = (e.killed == true)
   local name = entity.get_name(e.victim) or ('#' .. tostring(e.victim))
   local kstr = e.killed and ' [k]' or ''
   local mm = (p_aim and p_aim ~= 'body' and p_aim ~= grp) and (' ~' .. p_aim) or ''
   if CFG.v_log then
    H.plog(string.format('hit %s %s -%d (%d)%s%s', name, grp, dmg, math.floor(e.remainingHealth or 0), kstr, mm), 238, 238, 242)
   end
   H.pshot(string.format('hit %s %s -%d%s%s s%.0f hc%.0f c%d d%.0f [%s]', p_wep, grp, dmg, kstr, mm, p_spd, p_hc, p_chk, p_dst, rmode))
  elseif target > 0 then
   local rp = RES.players[target]
   local rmode = (rpend and rpend.mode) or (rp and rp.amode) or 'auto'
   if rpend then
    rmode = string.format('%s #%d %d/%d', rmode, target, rpend.cond or 0, rpend.ph or 0)
   end
   local rs = C.rsn[tonumber(e.missReason) or 0] or (e.reason ~= '' and e.reason) or (rpend and rpend.reason) or 'unclassified'
   local rl = string.lower(tostring(rs))
   TEL.m = TEL.m + 1; ws.m = ws.m + 1
   H.inc(TEL.mr, rs)
   local tally = H.rstat(rpend and rpend.mode or rmode)
   tally.m = tally.m + 1
   H.res_note_miss(target, e.cmdNumber, rs, e.missReason, e.tick)
   if rl == 'spread' then H.add_spread(ws, p_wc, p_spd, p_hc, p_chk, p_dst, p_bt) end
   local name = entity.get_name(target) or 'enemy'
   if CFG.v_log then H.plog(string.format('miss %s (%s)', name, rs), 148, 148, 156) end
   H.pshot(string.format('miss(%s) %s %s s%.0f hc%.0f c%d d%.0f bt%s [%s]', rs, p_wep, p_aim or '?', p_spd, p_hc, p_chk, p_dst, p_bt and '1' or '0', rmode))
   if rpend and rs == 'unclassified' then
    rpend.unclassified = TEL.slog[#TEL.slog]
    rpend.metrics = {ws, p_wc, p_spd, p_hc, p_chk, p_dst, p_bt}
   end
  end
 end
 if CFG.ab_en and not melee and e.shooter and e.shooter ~= lp and entity.is_enemy(e.shooter) then
  if e.start and e.impact and (globals.realtime() - ST.view_at < 0.25 or entity.is_alive(lp)) then
   local ex, ey, ez = entity.get_eye_position()
   if ex and H.sdist(vector.new(ex, ey, ez), e.start, e.impact) <= 64 then
    H.anti_brute(e.shooter, e.cmdNumber, e.tick)
   end
  end
 end
end)
client.set_event_callback('player_hurt', function(e)
 if ST.standby then return end
 local lp = entity.get_local_player()
 if e.slot == lp then
  if e.attacker and e.attacker ~= lp and bit.band(e.flags or 0, 8) == 0 then
   ST.threat, ST.threat_at = e.attacker, globals.realtime()
  end
  if bit.band(e.flags or 0, 8) == 0 then H.anti_brute(e.attacker, e.cmdNumber, e.tick) end
  if e.killed then
   TEL.d = TEL.d + 1
   if e.attacker and e.attacker ~= lp then
    ST.thr_k[e.attacker] = (ST.thr_k[e.attacker] or 0) + 1
   end
   local kn = (e.attacker and entity.get_name(e.attacker)) or '?'
   local kw = e.attacker and entity.get_weapon(e.attacker) or nil
   local kwn = (kw and (kw.model or kw.name or kw.Name)) or '?'
   local dist = (e.start and e.impact) and math.floor((e.impact - e.start).Magnitude) or 0
   local rl = (rage and rage.get_last and rage.get_last()) or {}
   local line = string.format('%s(%s) %s -%d @%d | %s s%.0f | d%.0f c%d | %s',
    kn, kwn, H.ngrp(e.group), math.floor(e.damage or 0), dist,
    CACHE.wname, CACHE.spd, ST.aa.d, ST.aa.c, tostring(rl.status or '?'))
   if ST.manual ~= 0 then line = line .. (ST.manual == 1 and ' / left' or ST.manual == 2 and ' / right' or ' / back') end
   if ST.fs ~= 0 then line = line .. ' / fs' .. ST.fs end
   local dt = globals.realtime() - (ST.fire_times[e.attacker] or -10)
   if e.attacker and dt >= 0 and dt <= 1.5 then
    TEL.reply = TEL.reply + 1
    line = line .. string.format(' | fired %.0fms', dt * 1000)
   else
    TEL.early = TEL.early + 1
    line = line .. ' | no fire 1.5s'
   end
   local ec = CACHE.en[e.attacker]
   local age = ec and globals.realtime() - ec.wb_at or 999
   if age < 0.4 and ec.wb_id == CACHE.wid then
    line = line .. string.format(' | probe %.0f %s %.0fms', ec.wb_dmg, ec.wb_mode or 'center', age * 1000)
   elseif H.fresh(ec, globals.realtime()) and ec.vis then
    line = line .. string.format(' | visible %.0fms', (globals.realtime() - (ec.exposed or ec.vis_at)) * 1000)
   else
    line = line .. ' | no probe'
   end
   table.insert(TEL.dlog, line)
   while #TEL.dlog > 5 do table.remove(TEL.dlog, 1) end
   H.reset_motion()
  end
  return
 end
 if e.shooter == lp or e.attacker == lp then
  if CFG.v_snd then
   if e.killed and #CFG.snd_kill > 0 then H.play_id(CFG.snd_kill)
   elseif H.ngrp(e.group) == 'head' and #CFG.snd_hs > 0 then H.play_id(CFG.snd_hs)
   else H.play_id(CFG.snd_hit) end
  end
 end
end)
client.set_event_callback('round_start', function()
 if ST.standby then return end
 TEL.rnd = TEL.rnd + 1
 local shift = H.rs_yaw:get()
 ST.rnd_yaw = (math.random() * 2 - 1) * shift
 ST.rnd_side = math.random() < 0.5 and -1 or 1
 ST.ghost = nil
 ST.ab_flip = {}; ST.ab_stage = {}; ST.ab_time = {}; ST.ab_cnt = 0; ST.ps_t = 0; ST.in_cd = false; ST.manual = 0
 H.reset_motion(); TEL.pend = {}; ST.wf = {}; ST.dmg_fx = {}
 ST.bomb.planted = false; ST.bomb.def = false
 for slot, p in pairs(RES.players) do H.res_save_traits(slot, p) end
 RES.players = {}; RES.pending = {}; RES.seen_miss = {}; RES.q = {}
end)
client.set_event_callback('round_end', function()
 ST.bomb.planted = false; ST.bomb.def = false
 if not ST.standby and con_win:is_open() then H.refresh_con(false) end
end)
function H.menu_state()
 return ui.is_menu_open() or win:is_open() or con_win:is_open() or false
end
function H.render_begin(sw, sh, now, ft)
 if sw ~= ST.sw or sh ~= ST.sh then H.calc_scale(sw, sh) end
 local native = ui.is_menu_open()
 local menu_open = native or win:is_open() or con_win:is_open() or false
 ST.menu_open = menu_open
 if not native and CFG.tp_en and ST.boot_done and now - ST.view_at < 0.3 then
  if ST.cam_prev then
   TEL.cam_frames = TEL.cam_frames + 1
   if ST.cam_prev == ST.cam_seq then
    TEL.cam_gaps = TEL.cam_gaps + 1
    if menu_open then TEL.gaps_menu = TEL.gaps_menu + 1 end
    ST.slow_until = now + 0.7
   elseif ST.pivot then
    local x, y, z = client.camera_position()
    if x then
     local dx, dy, dz = x - ST.pivot.X, y - ST.pivot.Y, z - ST.pivot.Z
     local near = dx * dx + dy * dy + dz * dz < 24 * 24
     if near and not ST.camera_short then TEL.short = TEL.short + 1 end
     ST.camera_short = near
    end
   else
    ST.camera_short = false
   end
  end
  ST.cam_prev = ST.cam_seq
 else
  ST.cam_prev = nil
 end
 if not menu_open and ST.menu_dim < 0.02 and (ST.snow_alpha or 0) < 0.02 then return false end
 ft = math.min(ft, 0.05)
 local sc = ST.sc
 local anim_k = 1 - math.exp(-ft * 16)
 local want_dim = (CFG.v_dim and menu_open and ST.boot_done and not win:is_open()) and 1 or 0
 ST.menu_dim = ST.menu_dim + (want_dim - ST.menu_dim) * anim_k
 if ST.menu_dim > 0.02 then
  H.d_rect(0, 0, sw, sh, 6, 6, 8, math.floor(88 * ST.menu_dim + 0.5))
 end
 local snow = menu_open and ST.is_dec and CFG.v_snow and 1 or 0
 local alpha = ST.snow_alpha or 0
 alpha = alpha + (snow - alpha) * anim_k
 ST.snow_alpha = alpha
 if alpha > 0.02 and ST.is_dec and CFG.v_snow then
  if math.abs(sw - ST.snow_w) > 8 or math.abs(sh - ST.snow_h) > 8 then H.init_snow(sw, sh) end
  local boost = alpha * (1 + ST.menu_dim * 0.55)
  local wind = math.sin(now * 0.45) * 8
  local drift = math.sin(now * 0.7)
  local dt = sc * ft
  local fl = ST.flakes
  for i = 1, #fl do
   if ST.draw_n >= 330 then break end
   local f = fl[i]
   f.y = f.y + f.sp * dt
   f.x = f.x + (drift * f.dr + wind) * dt
   if f.y > sh + 3 then
    f.y = -3
    f.x = math.random() * sw
   end
   if f.x < -4 then f.x = sw + 3
   elseif f.x > sw + 4 then f.x = -3 end
   local sz = math.max(1, math.floor(f.sz * sc + 0.5))
   local al = utils.clamp(math.floor(f.al * boost + 0.5), 1, 155)
   H.d_rect(math.floor(f.x + 0.5), math.floor(f.y + 0.5), sz, sz, 224, 228, 236, al)
  end
 end
 if menu_open then
  H.draw_panels(sw, sh, sc, CFG.ar, CFG.ag, CFG.ab, anim_k, true)
 end
 return menu_open
end
-- эффект «глитч»: тёмно-красный перелив, раз в ~1.4 с короткий сбой с двумя смещёнными копиями
function H.glitch_title(cx, y, label, size, now)
 local left = cx - math.floor(renderer.measure_text(label, size, 'ui_bold') / 2)
 local phase = now * 0.7
 local glitch = phase - math.floor(phase) < 0.18
 local jitter = 0
 if glitch then
  H.d_txt(left - 3, y, label, {size = size, font = 'ui_bold', color = {255, 32, 64, 220}})
  H.d_txt(left + 3, y + 1, label, {size = size, font = 'ui_bold', color = {96, 16, 32, 230}})
  jitter = math.floor(math.sin(now * 90) * 2 + 0.5)
 end
 for i = 1, #label do
  local wave = (math.sin(now * 4 - i * 0.7) * 0.5 + 0.5) ^ 2
  local color = glitch and {238, 238, 238, 255}
   or {math.floor(120 + 125 * wave), math.floor(8 + 45 * wave), math.floor(20 + 45 * wave), 255}
  H.d_txt(left + jitter + renderer.measure_text(string.sub(label, 1, i - 1), size, 'ui_bold'), y, string.sub(label, i, i),
   {size = size, font = 'ui_bold', outline = true, color = color})
 end
end
client.set_event_callback('paint', function()
 if ST.standby then return end
 TEL.draw_max = math.max(TEL.draw_max, ST.draw_n)
 ST.rf = ST.rf + 1
 ST.draw_n = 0
 if ST.draw_fresh and ST.menu_open then TEL.ui_lost = TEL.ui_lost + 1 end
 ST.draw_fresh = true
 local now = globals.realtime()
 local ft = math.max(globals.frametime(), 0.001)
 if ft > 0.022 then ST.slow_until = now + 0.55 end
 ST.slow = H.opt.calc:get() or now < (ST.slow_until or 0)
 ST.avg_dt = ST.avg_dt and ST.avg_dt + (ft - ST.avg_dt) * 0.08 or ft
 local sw, sh = client.screen_size()
 local menu_open = H.menu_state()
 ST.menu_open = menu_open
 if menu_open then return end
 if sw ~= ST.sw or sh ~= ST.sh then H.calc_scale(sw, sh) end
 if ST.boot_done then
  TEL.fs = TEL.fs + ft; TEL.fn = TEL.fn + 1
  TEL.fmin = math.min(TEL.fmin, 1 / ft)
 end
 local anim_k = 1 - math.exp(-ft * 14)
 if #ST.dmg_fx > 0 then
  for i = #ST.dmg_fx, 1, -1 do
   local df = ST.dmg_fx[i]
   local age = now - df.at
   if age > 0.78 then
    table.remove(ST.dmg_fx, i)
   else
    if not ST.slow and now >= (df.next_at or 0) then
     df.next_at = now + 0.033
     local ok_u, ok_a = pcall(renderer.update_effect, df.id, {position = df.pos + vector.new(0, age * 20, 0)})
     if not ok_u or ok_a == false then table.remove(ST.dmg_fx, i) end
    end
   end
  end
 end
 local sc = ST.sc
 local cx, cy = math.floor(sw * 0.5), math.floor(sh * 0.5)
 local ar, ag, ab = CFG.ar, CFG.ag, CFG.ab
 local lp = entity.get_local_player()
 local alive = now - ST.view_at < 0.25 or now - ST.cmd_at < 0.15
 if CFG.v_bomb and ST.bomb.planted then
  local ct = globals.curtime()
  local left = math.max(0, ST.bomb.exp - ct)
  if left <= 0 then
   ST.bomb.planted = false
  else
   local bw4 = math.floor(172 * sc)
   local bh4 = math.floor((ST.bomb.def and 34 or 24) * sc)
   local bx4, by4 = cx - math.floor(bw4 * 0.5), math.floor(42 * sc)
   H.d_rect(bx4, by4, bw4, bh4, 10, 10, 12, 234)
   H.d_out(bx4, by4, bw4, bh4, 40, 40, 46, 255, 1)
   local frac = utils.clamp(left / ST.bomb.tot, 0, 1)
   H.d_rect(bx4 + 1, by4 + bh4 - 3, math.max(1, math.floor((bw4 - 2) * frac)), 2, 238, 238, 242, 245)
   local site = ST.bomb.site and (' ' .. string.lower(tostring(ST.bomb.site))) or ''
   H.d_txt(bx4 + math.floor(8 * sc), by4 + math.floor(4 * sc), 'c4' .. site,
    {size = H.fsz(11), font = 'code', align = 'left', outline = true, color = {238, 238, 242, 255}})
   H.d_txt(bx4 + bw4 - math.floor(8 * sc), by4 + math.floor(4 * sc), string.format('%.1fs', left),
    {size = H.fsz(11), font = 'code', align = 'right', outline = true, color = {182, 188, 198, 255}})
   if ST.bomb.def then
    local dleft = math.max(0, ST.bomb.def_end - ct)
    local ok_def = dleft <= left
    H.d_txt(cx, by4 + math.floor(17 * sc), string.format('defuse %.1fs%s', dleft, ok_def and '' or ' [late]'),
     {size = H.fsz(10), font = 'code', align = 'center', outline = true, color = {245, 245, 248, 245}})
   end
  end
 end
 if alive and CFG.v_hm and (now - ST.hm_t) < 0.24 then
  local age = now - ST.hm_t
  local al = math.floor(255 * H.ease_out(1 - age / 0.24))
  local gap = math.max(2, math.floor(3.5 * sc + 0.5))
  local arm = math.max(3, math.floor(4.5 * sc + 0.5))
  local hi = ST.hm_k or ST.hm_hs
  local r = hi and 255 or ar
  local g = hi and 255 or ag
  local b = hi and 255 or ab
  local sa = math.floor(al * 0.65)
  H.d_line(cx + gap, cy + gap, cx + gap + arm, cy + gap + arm, 0, 0, 0, sa, 2.4)
  H.d_line(cx - gap, cy + gap, cx - gap - arm, cy + gap + arm, 0, 0, 0, sa, 2.4)
  H.d_line(cx + gap, cy - gap, cx + gap + arm, cy - gap - arm, 0, 0, 0, sa, 2.4)
  H.d_line(cx - gap, cy - gap, cx - gap - arm, cy - gap - arm, 0, 0, 0, sa, 2.4)
  H.d_line(cx + gap, cy + gap, cx + gap + arm, cy + gap + arm, r, g, b, al, 1.2)
  H.d_line(cx - gap, cy + gap, cx - gap - arm, cy + gap + arm, r, g, b, al, 1.2)
  H.d_line(cx + gap, cy - gap, cx + gap + arm, cy - gap - arm, r, g, b, al, 1.2)
  H.d_line(cx - gap, cy - gap, cx - gap - arm, cy - gap - arm, r, g, b, al, 1.2)
 end
 if alive and ST.qp_org then
  local qx, qy = renderer.world_to_screen(ST.qp_org[1], ST.qp_org[2] + 2, ST.qp_org[3])
  if qx and qy then
   local qs = math.max(4, math.floor(5 * sc + 0.5))
   local qa = ST.qp_ret and 255 or 170
   H.d_out(qx - qs, qy - qs, qs * 2, qs * 2, 0, 0, 0, math.floor(qa * 0.6), 1)
   H.d_out(qx - qs + 1, qy - qs + 1, qs * 2 - 2, qs * 2 - 2, 238, 238, 242, qa, 1)
   H.d_rect(qx - 1, qy - 1, 2, 2, 238, 238, 242, qa)
  end
 end
 if alive and CFG.v_nade then
  if now >= (ST.nade_at or 0) then
   ST.nade_at = now + (ST.slow and 0.12 or 0.05)
   local ok, list = pcall(entity.get_grenades)
   ST.nades = ok and list or nil
  end
  local nades = ST.nades
  if type(nades) == 'table' then
   local warn = nil
   for index, g in ipairs(nades) do
    if index > 8 then break end
    if not g.active and g.landing and g.thrower ~= lp and entity.is_enemy(g.thrower) and g.type ~= 'smoke' then
     local sx, sy = renderer.world_to_screen(g.landing.X, g.landing.Y + 8, g.landing.Z)
     if sx and sy then
      local w2 = math.floor(96 * sc)
      local h2 = math.floor(18 * sc)
      H.d_rect(sx - w2 * 0.5, sy - h2 * 0.5, w2, h2, 10, 10, 12, 224)
      H.d_out(sx - w2 * 0.5, sy - h2 * 0.5, w2, h2, 236, 236, 242, 224, 1)
      H.d_txt(sx, sy - h2 * 0.32, string.format('%s %.1f', string.lower(tostring(g.type or 'he')), g.time_left or 0),
       {size = H.fsz(10), font = 'code', align = 'center', outline = true, color = {245, 245, 248, 255}})
     end
     if CACHE.org then
      local nd = (g.landing - CACHE.org).Magnitude
      if nd <= 350 and (not warn or nd < warn.d) then
       warn = {d = nd, t = string.lower(tostring(g.type or 'he')), tl = g.time_left or 0}
      end
     end
    end
   end
   if warn then
    local ww = math.floor(156 * sc)
    local wh = math.floor(20 * sc)
    local wx, wy = cx - math.floor(ww * 0.5), math.floor(sh * 0.24)
    H.d_rect(wx, wy, ww, wh, 10, 10, 12, 232)
    H.d_out(wx, wy, ww, wh, 238, 238, 242, 235, 1)
    H.d_txt(cx, wy + math.floor(3 * sc), string.format('! %s %dhu (%.1fs)', warn.t, math.floor(warn.d), warn.tl),
     {size = H.fsz(11), font = 'code', align = 'center', outline = true, color = {248, 248, 250, 255}})
   end
  end
 end
 if alive and CFG.v_osa and not menu_open then
  if now >= ST.cb_at then ST.cb_at = now + (ST.cb_mode and 4 or 0.6); pcall(H.calibrate_cam, cx) end
  if ST.cb_mode and now >= ST.osa_at then
   ST.osa_at = now + (ST.slow and 0.14 or 0.065)
   local list = {}
   local _, yaw = client.camera_angles()
   if yaw and CACHE.org then
    local fwd = H.fwd_for(ST.cb_mode, yaw)
    local rgt = H.fwd_for(ST.cb_mode, yaw + ST.cb_rdeg)
    local rad = math.min(sw, sh) * 0.28
    local sz1, sz2 = 9 * sc, 4.5 * sc
    for _, ec in pairs(CACHE.en) do
     if ec.org and now - ec.at < 0.45 then
      local sx, sy = renderer.world_to_screen(ec.org.X, ec.org.Y + 42, ec.org.Z)
      if not (sx and sx > 36 and sx < sw - 36 and sy > 36 and sy < sh - 36) then
       local dx, dz = ec.org.X - CACHE.org.X, ec.org.Z - CACHE.org.Z
       local ang = math.atan2(dx * rgt.X + dz * rgt.Z, dx * fwd.X + dz * fwd.Z)
       local sa, ca = math.sin(ang), math.cos(ang)
       local ax, ay = cx + sa * rad, cy - ca * rad
       list[#list + 1] = {ax + sa * sz1, ay - ca * sz1, ax + ca * sz2, ay + sa * sz2, ax - ca * sz2, ay - sa * sz2}
      end
     end
    end
   end
   ST.osa_list = list
  end
  for _, p in ipairs(ST.osa_list) do
   H.d_tri(p[1], p[2], p[3], p[4], p[5], p[6], 238, 238, 242, 200)
  end
 end
 if alive and CFG.v_ind then
  local target_off = ST.scope and (36 * sc) or 0
  ST.scope_off = utils.lerp(ST.scope_off, target_off, anim_k)
  local ix = math.floor(cx + ST.scope_off + 0.5)
  local y = cy + math.floor(32 * sc)
  H.glitch_title(ix, y - 2, 'Drama', H.fsz(13), now)
  local tgt_bar = utils.clamp((ST.aa.amt or 0) / 58, 0, 1) * ST.side
  ST.aa_bar = ST.aa_bar + (tgt_bar - ST.aa_bar) * anim_k
  local bw2 = math.floor(24 * sc)
  H.d_rect(ix - bw2, y + math.floor(13 * sc), bw2 * 2, 2, 26, 26, 30, 210)
  local fill = math.floor(math.abs(ST.aa_bar) * bw2 + 0.5)
  if fill > 0 then
   if ST.aa_bar > 0 then H.d_rect(ix, y + math.floor(13 * sc), fill, 2, ar, ag, ab, 245)
   else H.d_rect(ix - fill, y + math.floor(13 * sc), fill, 2, ar, ag, ab, 245) end
  end
  local step_y = math.max(H.fsz(10) + 1, math.floor(11 * sc))
  y = y + math.floor(19 * sc)
  local f10 = H.fsz(10)
  if CFG.aa_ps and ((now < ST.ps_t) or ST.in_cd) then
   H.d_txt(ix, y, 'shield', {size = f10, font = 'code', align = 'center', outline = true, color = {245, 245, 248, 255}})
   y = y + step_y
  end
  if ST.wb_mode and CACHE.any_wb then
   H.d_txt(ix, y, 'wb ' .. math.floor(CACHE.best_wb), {size = f10, font = 'code', align = 'center', outline = true, color = {228, 228, 234, 245}})
   y = y + step_y
  end
  local sb = ST.hc_b[CACHE.wc] or 0
  if sb > 0 then
   H.d_txt(ix, y, 'sg +' .. sb .. '%', {size = f10, font = 'code', align = 'center', outline = true, color = {180, 180, 188, 235}})
   y = y + step_y
  end
  if ST.clutch then
   H.d_txt(ix, y, 'clutch', {size = f10, font = 'code', align = 'center', outline = true, color = {255, 255, 255, 255}})
   y = y + step_y
  end
  ST.ind_x, ST.ind_bottom = ix, y
 end
 if alive and CFG.v_arr then
  local off = math.floor(42 * sc)
  local bh = math.floor(12 * sc)
  local lc = (ST.manual == 1) and {255, 255, 255, 255} or ((ST.side == 1) and {ar, ag, ab, 230} or {30, 30, 34, 110})
  local rc = (ST.manual == 2) and {255, 255, 255, 255} or ((ST.side == -1) and {ar, ag, ab, 230} or {30, 30, 34, 110})
  H.d_rect(cx - off - 2, cy - math.floor(bh * 0.5), 2, bh, lc[1], lc[2], lc[3], lc[4])
  H.d_rect(cx + off, cy - math.floor(bh * 0.5), 2, bh, rc[1], rc[2], rc[3], rc[4])
 end
 if CFG.v_log and #ST.logs > 0 then
  local row_h = math.floor(15 * sc)
  local base_y = math.floor(82 * sc)
  local f12 = H.fsz(12)
  for i = #ST.logs, 1, -1 do if now - ST.logs[i].at > 4.5 then table.remove(ST.logs, i) end end
  for i, e in ipairs(ST.logs) do
   local age = now - e.at
   local fin = H.ease_out(age / 0.18)
   local fout = (age > 3.5) and utils.clamp(4.5 - age, 0, 1) or 1
   local a = math.floor(255 * math.min(fin, fout))
   local ty = base_y + (i - 1) * row_h
   e.y = e.y and (e.y + (ty - e.y) * anim_k) or (ty - 6)
   local lx = math.floor(14 * sc - (1 - fin) * 14)
   H.d_txt(lx, math.floor(e.y + 0.5), e.t, {size = f12, font = 'code', align = 'left', outline = true, color = {e.r, e.g, e.b, a}})
  end
 end
 H.draw_panels(sw, sh, sc, ar, ag, ab, anim_k, false)
end)
client.set_event_callback('paint_ui', function()
 if ST.standby then return end
 if not ST.draw_fresh then
  ST.rf = ST.rf + 1
  ST.draw_n = 0
 end
 ST.draw_fresh = false
 local sw, sh = client.screen_size()
 local now = globals.realtime()
 H.render_begin(sw, sh, now, math.max(0.001, globals.frametime()))
 TEL.draw_max = math.max(TEL.draw_max, ST.draw_n)
 if ST.boot_done then return end
 local sc = ST.sc
 local age = now - ST.boot_t0
 if age >= ST.boot_dur then
  ST.boot_done = true
  if ui.is_menu_open() then
   ST.want_open = true
   gui.notify('close the game menu to open Drama', {title = 'Drama', duration = 3, color = {CFG.ar, CFG.ag, CFG.ab}})
  else
   pcall(function() win:set_open(true) end)
  end
  return
 end
 local fin = H.ease_out(age / 0.24)
 local fout = (age > ST.boot_dur - 0.25) and utils.clamp((ST.boot_dur - age) / 0.25, 0, 1) or 1
 local a = math.min(fin, fout)
 local prog = H.ease_out(age / (ST.boot_dur - 0.16))
 H.d_rect(0, 0, sw, sh, 0, 0, 0, math.floor(125 * a))
 local bw = math.floor(230 * sc)
 local bh = math.floor(72 * sc)
 local bx = math.floor((sw - bw) * 0.5)
 local by = math.floor((sh - bh) * 0.5 + (1 - fin) * 8)
 H.d_rect(bx, by, bw, bh, 10, 10, 12, math.floor(248 * a))
 H.d_out(bx, by, bw, bh, 42, 42, 48, math.floor(255 * a), 1)
 if ST.logo then
  local lw, lh = math.floor(38 * sc), math.floor(20 * sc)
  H.d_tex(ST.logo, bx + math.floor((bw - lw) * 0.5), by + math.floor(13 * sc), lw, lh, 238, 238, 242, math.floor(255 * a))
 else
  H.d_txt(bx + bw * 0.5, by + math.floor(13 * sc), 'bw', {size = H.fsz(18), font = 'ui_bold', align = 'center', color = {238, 238, 242, math.floor(255 * a)}})
 end
 local st_txt = (prog < 0.4) and 'init' or ((prog < 0.8) and 'syncing' or 'ready')
 H.d_txt(bx + bw * 0.5, by + math.floor(38 * sc), st_txt, {size = H.fsz(10), font = 'code', align = 'center', color = {145, 145, 154, math.floor(235 * a)}})
 local pad = math.floor(22 * sc)
 local py = by + math.floor(56 * sc)
 H.d_rect(bx + pad, py, bw - pad * 2, 2, 28, 28, 34, math.floor(255 * a))
 H.d_rect(bx + pad, py, math.max(2, math.floor((bw - pad * 2) * prog)), 2, 238, 238, 242, math.floor(255 * a))
end)
client.set_event_callback('shutdown', function()
 if ST.standby then return end
 pcall(ui.set_builtin_indicators, true)
 pcall(client.set_smoke_hidden, false)
 pcall(client.reset_sky)
end)
do
 local damage_prefix = {scout = 'scout.', awp = 'awp.', auto = 'auto.', deagle = 'deagle.', r8 = 'revolver.', pistol = 'pistol.'}
 local button_open = 0

 local function read_setting(key)
  local ok, value = pcall(ui.get_setting, key)
  if ok then return value end
 end

 local shown_side, shown_amount, next_sample = 1, 0, 0

 local function draw_indicators()
  if win:is_open() or CACHE.hp <= 0 or not H.ind_on:get() then return end
  local me = entity.get_local_player()
  if not me or not entity.is_alive(me) then return end
  local now = globals.realtime()
  if now >= next_sample then -- чтобы полоска не мельтешила при джиттере
   next_sample = now + 0.08
   local fresh = CFG.aa_en and now - (ST.ind_at or 0) < 0.3
   shown_side = fresh and ST.ind_side or shown_side
   shown_amount = fresh and ST.ind_amt or 0
  end
  local width, height = client.screen_size()
  local x = math.floor(width / 2) + (ST.scope and 44 or 0)
  local y = math.floor(height / 2) + H.ind_y:get()
  local r, g, b = CFG.ar, CFG.ag, CFG.ab

  local function text(label, size, font, cr, cg, cb, ca)
   renderer.text_ex(x, y, label, {font = font, size = size, align = 'center', outline = true, color = {cr, cg, cb, ca or 255}})
  end

  local left = x - math.floor(renderer.measure_text('drama', 15, 'ui_bold') / 2)
  renderer.text_ex(left, y, 'dra', {font = 'ui_bold', size = 15, outline = true, color = {190, 190, 190, 255}})
  renderer.text_ex(left + renderer.measure_text('dra', 15, 'ui_bold'), y, 'ma', {font = 'ui_bold', size = 15, outline = true, color = {r, g, b, 255}})
  y += 18

  local half = 32
  local fill = math.floor(utils.clamp(shown_amount / 58, 0, 1) * half + 0.5)
  renderer.rectangle(x - half - 1, y - 1, half * 2 + 2, 6, 10, 10, 10, 230)
  if fill > 0 then
   renderer.rectangle(shown_side > 0 and x or x - fill, y, fill, 4, r, g, b, 255)
  end
  renderer.rectangle(x - 1, y - 2, 2, 8, 255, 255, 255, 255)
  y += 8

  text(math.floor(shown_amount + 0.5) .. '°', 11, 'code', 255, 255, 255)
  y += 13

  local state = entity.get_local_state()
  local move = state and state.move
  local label = 'STANDING'
  if move then
   local v = move.velocity
   if move.onGround == false then label = 'IN AIR'
   elseif (move.duckAmount or 0) > 0.5 then label = 'CROUCH'
   elseif v and v.X * v.X + v.Z * v.Z > 25 then label = 'MOVING' end
  end
  text(label, 11, 'code', 255, 255, 255)
  y += 13

  y += 30 -- место под DT и MD

  if ST.fs ~= 0 then
   text('FS', 11, 'code', 170, 170, 170)
  end
 end

 local stored = storage.get('drama_menu_button')
 local position = type(stored) == 'table' and stored or {24, 120}
 local press

 -- Прямого определения устройства в API нет. Кнопка видна, пока не нажата
 -- клавиша физической клавиатуры (W, A, S, D или RightShift): тогда это ПК.
 local is_pc, shift_down = false, false

 client.set_event_callback('paint_ui', function()
  if ST.standby then return end
  draw_indicators()
  local shift = client.key_state('RightShift') == true
  if not is_pc and (shift or client.key_state('W') or client.key_state('A')
    or client.key_state('S') or client.key_state('D')) then
   is_pc, press = true, nil
   gui.notify('меню открывается на RightShift', {title = 'Drama', duration = 4})
  end
  if shift and not shift_down then win:set_open(not win:is_open()) end
  shift_down = shift
  if is_pc then return end
  local mouse_x, mouse_y = client.mouse_position()
  local down = client.key_state('Mouse1')
  local x, y = position[1], position[2]
  if down and press == nil then
   local inside = mouse_x >= x and mouse_x <= x + 64 and mouse_y >= y and mouse_y <= y + 34
   press = inside and {x = mouse_x, y = mouse_y, left = x, top = y, moved = false} or false
  elseif down and press then
   local shift_x, shift_y = mouse_x - press.x, mouse_y - press.y
   if math.abs(shift_x) + math.abs(shift_y) > 12 then press.moved = true end
   if press.moved then position = {press.left + shift_x, press.top + shift_y} end
  elseif not down then
   if press and press.moved then storage.set('drama_menu_button', position) end
   if press and not press.moved then win:set_open(not win:is_open()) end
   press = nil
  end
  button_open += ((win:is_open() and 1 or 0) - button_open) * math.min(1, globals.frametime() * 10)
  renderer.rounded_rectangle(position[1], position[2], 64, 34, 16, 16, 18, 225, 8)
  renderer.rectangle(position[1] + 32 - 10 - button_open * 14, position[2] + 28, 20 + button_open * 28, 2, CFG.ar, CFG.ag, CFG.ab, 255)
  renderer.text_ex(position[1] + 32, position[2] + 8, win:is_open() and 'CLOSE' or 'DRAMA', {font = 'ui_bold', size = 13, align = 'center', color = {240, 240, 244, 255}})
 end)

 local forced = false
 local function sync_anti_aim()
  if ST.standby then return end
  if UI.aa_en:get() then
   forced = pcall(ui.set_setting, 'AA.enabled', true) or forced
  elseif forced then
   -- выключили: возвращаем ваши настройки игры
   pcall(ui.reset_setting, 'AA.enabled')
   forced = false
  end
 end
 sync_anti_aim()
 client.every(0.25, sync_anti_aim)
end

do
 local windows = {win, con_win}
 local opened, started = {}, {}
 do
 local tracers, effects = {}, {}
 local torso = {chest = true, stomach = true}

 local function hitboxes(slot, tick)
  local ok, boxes = pcall(entity.get_hitboxes, slot, nil, tonumber(tick))
  if ok and type(boxes) == 'table' and #boxes > 0 then return boxes end
  ok, boxes = pcall(entity.get_hitboxes, slot)
  if ok and type(boxes) == 'table' then return boxes end
  return {}
 end

 local function add_limbs(bones, anchor, limbs, part)
  local joined = {anchor}
  while #limbs > 0 do
   local best_index, best_joint, best_length = 1, anchor, math.huge
   for index, limb in ipairs(limbs) do
    for _, joint in ipairs(joined) do
     local length = (limb - joint).Magnitude
     if length < best_length then best_index, best_joint, best_length = index, joint, length end
    end
   end
   local limb = table.remove(limbs, best_index)
   table.insert(bones, {best_joint, limb, part})
   table.insert(joined, limb)
  end
 end

 local function shape(boxes)
  local parts, bones, arms, legs, centers = {}, {}, {}, {}, {}
  for _, box in ipairs(boxes) do
   if box.origin and box.size then
    local part = H.ngrp(box.group)
    table.insert(parts, {part = part, origin = box.origin, corners = H.box_corners(box)})
    if part == 'arm' then table.insert(arms, box.origin)
    elseif part == 'leg' then table.insert(legs, box.origin)
    elseif part then centers[part] = box.origin end
   end
  end
  local head, chest, stomach = centers.head, centers.chest, centers.stomach
  if head and chest and stomach then
   table.insert(bones, {head, chest, 'head'})
   table.insert(bones, {chest, stomach, 'chest'})
   add_limbs(bones, chest, arms, 'arm')
   add_limbs(bones, stomach, legs, 'leg')
  end
  return parts, bones
 end

 local function remove_slot(slot)
  for index = #effects, 1, -1 do
   if effects[index].slot == slot then table.remove(effects, index) end
  end
 end

 local function killed_already(slot)
  for _, effect in ipairs(effects) do
   if effect.slot == slot and effect.kill and effect.ends > globals.realtime() then return true end
  end
  return false
 end

 client.set_event_callback('player_hurt', function(e)
  if ST.standby or e.attacker ~= entity.get_local_player() or not e.slot or e.slot <= 0 then return end
  local kill = e.killed == true
  if kill then remove_slot(e.slot) elseif killed_already(e.slot) then return end
  if kill and not H.kill_fx:get() then return end
  if not kill and not UI.v_wf:get() then return end
  local parts, bones = shape(hitboxes(e.slot, e.tick))
  if #parts == 0 then return end
  if not kill then remove_slot(e.slot) end
  if kill then
   local oldest, count = nil, 0
   for index = #effects, 1, -1 do
    if effects[index].kill then oldest, count = index, count + 1 end
   end
   if count >= UI.fx_kill_max:get() then table.remove(effects, oldest) end
  end
  if #effects >= 6 then table.remove(effects, 1) end
  local life = (kill and UI.fx_kill_time:get() or UI.fx_hit_time:get()) / 10
  local mode = kill and UI.kill_type:get() or 1
  local center
  if mode >= 3 then
   life = mode == 3 and 1.3 or 1.1
   local sum = parts[1].origin
   for index = 2, #parts do sum = sum + parts[index].origin end
   center = sum * (1 / #parts)
  end
  if mode == 4 and renderer.effect and not H.opt.fx:get() then
   pcall(renderer.effect, 'sphere', center, {radius = 26, color = {255, 150, 40, 190}, life = .35, fade = .25})
   pcall(renderer.effect, 'ring', center, {radius = 70, width = 3, color = {255, 200, 80, 220}, life = .5, fade = .35})
  end
  table.insert(effects, {
   slot = e.slot, kill = kill, mode = mode, life = life, center = center, parts = parts, bones = bones, ends = globals.realtime() + life,
   part = not kill and H.ngrp(e.group) or nil,
   color = kill and {CFG.ar, CFG.ag, CFG.ab} or {236, 236, 242},
  })
 end)

 client.set_event_callback('shot', function(e)
  if ST.standby or not UI.v_tr:get() or e.shooter ~= entity.get_local_player() then return end
  if not e.start or not e.impact then return end
  local path = e.impact - e.start
  if path.Magnitude < 40 then return end
  if #tracers >= 16 then table.remove(tracers, 1) end
  local life = UI.tr_time:get() / 10
  local from = e.start + path.Unit * 24 - vector.new(0, 6, 0)
  table.insert(tracers, {from = from, to = e.impact, life = life, ends = globals.realtime() + life})
 end)

 local function clear()
  tracers, effects = {}, {}
 end
 client.set_event_callback('round_start', clear)

 local function matches(effect, part)
  if not effect.part then return true end
  return part == effect.part or (torso[effect.part] and torso[part]) == true
 end

 local function box_lines(corners, color, alpha)
  for edge = 1, #C.edges, 2 do
   renderer.world_line(corners[C.edges[edge]], corners[C.edges[edge + 1]], color[1], color[2], color[3], alpha, 1)
  end
 end

 local function bone_lines(effect, alpha, limbs_only)
  local color = effect.color
  for _, bone in ipairs(effect.bones) do
   local part = bone[3]
   if matches(effect, part) and (not limbs_only or part == 'arm' or part == 'leg') then
    renderer.world_line(bone[1], bone[2], color[1], color[2], color[3], alpha, 2)
   end
  end
 end

 local full = C.edges
 local faces = {1, 2, 1, 5, 2, 6, 5, 6, 3, 4, 3, 7, 4, 8, 7, 8}

 local function white_hitboxes(effect, alpha)
  local edges = (effect.kill and UI.fx_kill_max:get() > 1) and faces or full
  for _, item in ipairs(effect.parts) do
   if matches(effect, item.part) then
    for edge = 1, #edges, 2 do
     renderer.world_line(item.corners[edges[edge]], item.corners[edges[edge + 1]], 255, 255, 255, alpha, 1)
    end
   end
  end
 end

 local function draw_effect(effect, style, alpha)
  if style == 1 then return white_hitboxes(effect, alpha) end
  local color = effect.color
  if style == 2 then
   bone_lines(effect, alpha, false)
   for _, item in ipairs(effect.parts) do
    if item.part == 'head' and matches(effect, 'head') then box_lines(item.corners, color, alpha) end
   end
  elseif style == 3 then
   bone_lines(effect, alpha, true)
   for _, item in ipairs(effect.parts) do
    local limb = item.part == 'arm' or item.part == 'leg'
    if matches(effect, item.part) and (not limb or effect.part) then box_lines(item.corners, color, alpha) end
   end
  else
   for _, item in ipairs(effect.parts) do
    local x, y = renderer.world_to_screen(item.origin.X, item.origin.Y, item.origin.Z)
    if x and matches(effect, item.part) then
     renderer.circle(x, y, color[1], color[2], color[3], alpha, item.part == 'head' and 5 or 3, 0, 1)
    end
   end
  end
 end

 local function glow_line(a, b, alpha)
  renderer.world_line(a, b, 0, 230, 255, math.floor(alpha * 0.18), 9)
  renderer.world_line(a, b, 60, 240, 255, math.floor(alpha * 0.45), 4)
  renderer.world_line(a, b, 235, 255, 255, alpha, 1)
 end

 local function neon(effect, left)
  local alpha = math.floor(255 * math.min(1, left / 0.6) * (0.85 + 0.15 * math.sin(globals.realtime() * 12)))
  for _, bone in ipairs(effect.bones) do glow_line(bone[1], bone[2], alpha) end
  for _, item in ipairs(effect.parts) do
   if item.part == 'head' then
    for edge = 1, #faces, 2 do glow_line(item.corners[faces[edge]], item.corners[faces[edge + 1]], alpha) end
   end
  end
 end

 local function angel(effect, left)
  local t = 1 - left / effect.life
  local up = vector.new(0, t * t * 260, 0)
  local alpha = math.floor(255 * math.min(1, left / (effect.life * 0.75)))
  for _, item in ipairs(effect.parts) do
   for edge = 1, #faces, 2 do
    renderer.world_line(item.corners[faces[edge]] + up, item.corners[faces[edge + 1]] + up, 255, 250, 225, alpha, 1)
   end
   if item.part == 'head' then
    local top = item.origin + up + vector.new(0, 11, 0)
    local last
    for step = 0, 12 do
     local angle = step / 12 * math.pi * 2
     local point = top + vector.new(math.cos(angle) * 9, 0, math.sin(angle) * 9)
     if last then renderer.world_line(last, point, 255, 215, 90, alpha, 3) end
     last = point
    end
   end
  end
 end

 local function bomb(effect, left)
  local gone = effect.life - left
  local alpha = math.floor(255 * math.min(1, left / (effect.life * 0.6)))
  for index, item in ipairs(effect.parts) do
   local away = item.origin - effect.center
   local length = math.max(1, away.Magnitude)
   local speed = 110 + (index % 4) * 35
   local move = away * (speed * gone / length) + vector.new(0, 90 * gone - 160 * gone * gone, 0)
   local size = math.max(0.15, 1 - gone / effect.life)
   local origin = item.origin + move
   for edge = 1, #faces, 2 do
    local a = origin + (item.corners[faces[edge]] - item.origin) * size
    local b = origin + (item.corners[faces[edge + 1]] - item.origin) * size
    renderer.world_line(a, b, 255, 120 + (index % 3) * 45, 30, alpha, 2)
   end
  end
 end

 client.set_event_callback('paint', function()
  if ST.standby or win:is_open() then return end
  local now = globals.realtime()
  local color = UI.tr_color:get()
  local r, g, b = color.Color and color.Color.R * 255 or color[1], color.Color and color.Color.G * 255 or color[2], color.Color and color.Color.B * 255 or color[3]
  for index = #tracers, 1, -1 do
   local tracer = tracers[index]
   local left = tracer.ends - now
   if left <= 0 then
    table.remove(tracers, index)
   else
    local alpha = math.floor(255 * math.min(1, left / (tracer.life * 0.4)))
    renderer.world_line(tracer.from, tracer.to, r, g, b, alpha, UI.tr_width:get())
   end
  end
  local style = UI.fx_style:get()
  for index = #effects, 1, -1 do
   local effect = effects[index]
   local left = effect.ends - now
   if left <= 0 then
    table.remove(effects, index)
   elseif effect.mode == 2 then
    neon(effect, left)
   elseif effect.mode == 3 then
    angel(effect, left)
   elseif effect.mode == 4 then
    bomb(effect, left)
   else
    draw_effect(effect, style, math.floor(230 * math.min(1, left / 0.3)))
   end
  end
 end)
end

client.set_event_callback('paint_ui', function()
  local now = globals.realtime()
  for index, window in ipairs(windows) do
   local is_open = window:is_open()
   if is_open and not opened[index] then
    local x, y = window:get_position()
    if x then started[index] = {x = x, y = y, at = now} end
   end
   opened[index] = is_open
   local slide = started[index]
   if slide then
    local progress = H.ease_out((now - slide.at) / 0.25)
    window:set_position(slide.x, slide.y + math.floor((1 - progress) * 40))
    if progress >= 1 or not is_open then
     window:set_position(slide.x, slide.y)
     started[index] = nil
    end
   end
  end
 end)
end

-- ============================================================ Smart peek, teleport, resolver tags
do
 local mv = H.t_rg:group('Movement', 'left')
 local peek = mv:keybind('Smart peek', 'F', 'Hold', {flag = 'sp_key'})
 local peekOn = mv:toggle('Smart peek enabled', {default = false, flag = 'sp_on'})
 local tpOn = mv:toggle('Auto teleport in air (DT)', {default = false, flag = 'tp_air'})
 local tags = H.t_res:group('Tags', 'right'):toggle('Resolver tags on players', {default = false, flag = 'res_tags'})

 local anchor, back, since, held = nil, false, 0, false
 local function go_back()
  if anchor and not back then back, since = true, globals.realtime(); ST.mv_prev, ST.mv_bad = 1e9, 0 end
 end
 client.set_event_callback('shot', function(e)
  if not ST.standby and peekOn:get() and held and e.shooter == entity.get_local_player() then go_back() end
 end)
 client.set_event_callback('round_start', function() anchor, back, held = nil, false, false end)

 -- ключи настроек Double tap (общая и по оружию)
 local dt_keys, tp_at = nil, -10
 local function release_dt()
  for _, k in ipairs(dt_keys or {}) do pcall(ui.reset_setting, k) end
 end
 local function teleport()
  if not dt_keys then
   dt_keys = {}
   local ok, list = pcall(ui.list_settings, 'Rage.')
   for _, k in ipairs(ok and list or {}) do
    if string.sub(string.lower(k), -9) == 'doubletap' then dt_keys[#dt_keys + 1] = k end
   end
  end
  for _, k in ipairs(dt_keys) do pcall(ui.set_setting, k, false) end
  client.delay_call(0.1, release_dt)
 end
 client.set_event_callback('shutdown', release_dt)

 client.set_event_callback('setup_command', function(cmd)
  if ST.standby then return end
  local now = globals.realtime()

  if tpOn:get() and CACHE.air and now - tp_at > 1.0 and CACHE.any_vis and now - CACHE.sample_at < 0.2 then
   local ex = exploits and exploits.get_status and exploits.get_status()
   if ex and ex.double_tap == 'ready' then
    tp_at = now
    teleport()
   end
  end

  if not peekOn:get() then anchor, back, held = nil, false, false; return end
  local down = peek:get() == true
  local lp = entity.get_local_player()
  local x, y, z
  if lp then x, y, z = entity.get_origin(lp) end
  if not x then return end
  if down and not held then anchor, back = {x, y, z}, false end
  if held and not down then go_back() end
  held = down
  if not (back and anchor) then
   if not down then anchor = nil end
   return
  end
  local manual = not down and (client.key_state('W') or client.key_state('A') or client.key_state('S') or client.key_state('D'))
  if manual or now - since > 2 or H.move_to(cmd, x, z, anchor[1], anchor[3]) then
   back = false
   if not down then anchor = nil end
  end
 end)

 local function tag_text(slot)
  if not CFG.res_en then return 'resolver off', 150, 150, 150 end
  local r = RES.players[slot]
  if not r then return 'scan', 200, 200, 210 end
  if UI.res_side:get() > 1 then return 'forced', 140, 190, 255 end
  local b = H.res_bkt(r, r.acond, r.aph, true)
  if b and b.slock and b.locked > 0 then return 'locked', 120, 230, 140 end
  if r.total_misses > 0 then return 'miss x' .. r.total_misses, 255, 130, 110 end
  return 'scan', 200, 200, 210
 end
 client.set_event_callback('paint', function()
  if ST.standby or not tags:get() or win:is_open() then return end
  local n = 0
  for _, slot in ipairs(entity.get_players(true)) do
   if n >= 8 then break end
   if entity.is_alive(slot) then
    local x, y, z = entity.get_origin(slot)
    if x then
     local sx, sy = renderer.world_to_screen(x, y + 92, z)
     if sx then
      n = n + 1
      local text, r, g, b = tag_text(slot)
      H.d_txt(sx, sy, text, {size = H.fsz(12), font = 'code', align = 'center', outline = true, color = {r, g, b, 235}})
     end
    end
   end
  end
 end)
end

H.claim_lock()
H.safe('load', function()
 local data
 local ok, exists = pcall(isfile, C.cfg)
 if ok and exists then
  local read_ok, raw = pcall(readfile, C.cfg)
  if read_ok and raw then
   local parsed, result = pcall(utils.json_decode, raw)
   if parsed and type(result) == 'table' and type(result.gui) == 'table' then data = result
   else ST.err = 'invalid config, using session' end
  end
 end
 data = data or storage.get('bw_cfg_v8') or storage.get('bw_cfg_v7') or storage.get('bw_cfg_v6') or storage.get('bw_cfg_v5')
 if type(data) ~= 'table' then return end
 if type(data.gui) == 'table' then
  data.gui.t_en = false
  if data.ver ~= 8 then
   data.gui.rg_hs = false
   data.gui.aa_fll = math.max(tonumber(data.gui.aa_fll) or 13, 12)
   data.gui.aa_jst = 18
   data.gui.aa_jdk = 20
  end
  win:import(data.gui)
  H.aa_loaded()
 end
 local function position(key, file, x, y)
  local pair = storage.get(key) or file
  if type(pair) == 'table' and type(pair[1]) == 'number' and type(pair[2]) == 'number' then
   return utils.clamp(pair[1], 0, 1), utils.clamp(pair[2], 0, 1)
  end
  return x, y
 end
 ST.kb_nx, ST.kb_ny = position('bw_kb_pos', data.kb, ST.kb_nx, ST.kb_ny)
 ST.wm_nx, ST.wm_ny = position('bw_wm_pos', data.wm, ST.wm_nx, ST.wm_ny)
end)
H.safe('cfg', H.sync_all_cfg)
H.safe('wep', H.refresh_wep)
H.safe('setup', H.apply_setup)
ST.running = true


-- ============================================================ Anti-aim: выполнение
do
 local N = H.nl
 local E, base, rand, swapHit, rsSide, rsMod, variance = N.E, N.base, N.rand, N.swapHit, N.rsSide, N.rsMod, N.variance
 local dOn, dDt, dWhere, dPitch, dYaw, dChaos, dPat = N.dOn, N.dDt, N.dWhere, N.dPitch, N.dYaw, N.dChaos, N.dPat
 local swap, abat = 1, 0
 client.set_event_callback('player_hurt', function(e)
  if ST.standby or not swapHit:get() or e.slot ~= entity.get_local_player() then return end
  if globals.realtime() - abat > 0.2 then swap, abat = -swap, globals.realtime() end
 end)

 local roll = {mod = 0, yaw = 0}
 client.set_event_callback('round_start', function()
  swap = 1
  roll.mod = rsMod:get() and math.random(1, 4) or 0
 end)

 local function state_index()
  local st = entity.get_local_state()
  local m = st and st.move
  if not m then return 2 end
  if m.onGround == false then return 4 end
  if (m.duckAmount or 0) > 0.5 then return 5 end
  local v = m.velocity
  if v and math.sqrt(v.X * v.X + v.Z * v.Z) > 5 then return 3 end
  return 2
 end

 client.set_event_callback('anti_aim', function(c)
  if ST.standby or not CFG.aa_en then return end
  if c.bomb_action or c.legit_aa then return end
  if CFG.aa_use and ST.use_held then
   c.yaw = c.view_yaw or 0
   if c.view_pitch then c.pitch = c.view_pitch end
   c.desync_amount = 0
   return
  end
  local now = globals.realtime()
  if CFG.aa_bs and CACHE.knife_yaw and now - CACHE.sample_at < 0.21 then
   c.yaw = utils.normalize_yaw(CACHE.knife_yaw)
   c.pitch = 89
   c.desync_amount = 0
   return
  end

  local real = state_index()
  local e = E[real]
  if not e.over:get() then e = E[1] end
  local pk = c.packet or 0
  local phase = pk % 2 == 0 and 1 or -1
  local noise = math.sin(pk * 12.9898) * 43758.5453
  local rnd = (noise - math.floor(noise)) * 2 - 1

  local mod, range, speed = e.mod:get(), e.range:get(), e.speed:get()
  if H.rs_on:get() and roll.mod > 0 then mod, range = ({2, 3, 6, 8})[roll.mod], math.max(range, 28) end
  local off, dir = 0, phase
  if mod == 2 then off = phase * range * 0.5
  elseif mod == 3 then off = phase == 1 and range or -range * 0.25
  elseif mod == 4 then off = rnd * range * 0.5; dir = rnd >= 0 and 1 or -1
  elseif mod == 5 then off = (now * speed * 8) % 360; dir = off < 180 and 1 or -1
  elseif mod == 6 then local v = pk % 3 - 1; off = v * range * 0.5; if v ~= 0 then dir = v end
  elseif mod == 7 then local v = pk % 5 - 2; off = v * range * 0.25; if v ~= 0 then dir = v > 0 and 1 or -1 end
  elseif mod == 8 then local v = math.sin(now * speed * 0.15); off = v * range * 0.5; dir = v >= 0 and 1 or -1
  elseif mod == 9 then off = phase == 1 and range * 0.45 or -range * 0.18 end

  local fixed = e.side:get() == 2 and 1 or -1
  local dm, amount, side = e.dmode:get(), e.amount:get(), fixed
  if dm == 2 then side = phase
  elseif dm == 3 then side = rnd >= 0 and 1 or -1
  elseif dm == 4 then side = -dir
  elseif dm == 5 then amount = amount * (0.8 + 0.2 * math.sin(now * speed * 0.3))
  elseif dm == 6 then
   if pk % 3 == 0 then side = -side end
   amount = phase == 1 and amount or math.min(amount, 32)
  end
  if rand:get() > 0 then amount = amount + rnd * rand:get() end
  if CFG.aa_inv then side = -side end
  if H.rs_on:get() and rsSide:get() and ST.rnd_side == -1 then side = -side end
  side = side * swap

  local guard = now - CACHE.sample_at < 0.16 and CACHE.guard or nil
  local target = guard and CACHE.en[guard]
  local view = c.view_yaw or 0
  local facing = view
  local at = target and (target.org or target.eye)
  if base:get() == 2 and at and CACHE.org then
   facing = math.deg(math.atan2(CACHE.org.X - at.X, CACHE.org.Z - at.Z))
  end

  local ab_off = 0
  local ab = guard and ST.ab_time[guard]
  if CFG.ab_en and ab and now - ab.at < 7.5 then
   local stage = ST.ab_stage[guard] or 0
   if stage % 2 == 1 then side = -side end
   if stage > 0 then ab_off = side * (C.ab_yaw[stage] or 13) end
  end

  if CFG.aa_fs and ST.manual == 0 and c.eye and target and target.eye then
   if now >= ST.fs_at or ST.fs_slot ~= guard then
    ST.fs_at, ST.fs_slot = now + 0.1, guard
    ST.fs = H.eval_freestand(c.eye, target.eye, guard)
   end
   if ST.fs ~= 0 then side = ST.fs end
  else
   ST.fs, ST.fs_slot = 0, nil
  end

  local yaw
  if ST.manual == 1 then yaw = view + 90
  elseif ST.manual == 2 then yaw = view - 90
  elseif ST.manual == 3 then yaw = view + 180
  else
   yaw = facing + e.yaw:get() + off + ab_off
   if H.rs_on:get() then yaw = yaw + (ST.rnd_yaw or 0) end
  end

  local pm, pitch = e.pitch:get(), nil
  if pm == 1 then pitch = 89 elseif pm == 3 then pitch = -89 elseif pm == 4 then pitch = 0
  elseif pm == 5 then pitch = 89 * phase elseif pm == 6 then pitch = math.floor(rnd * 89) end

  local ex = exploits and exploits.get_status and exploits.get_status()
  local dt = ex and (ex.double_tap == 'ready' or ex.double_tap == 'charging')
  local where = dWhere:get()
  if dOn:get() and ST.manual == 0 and (not dDt:get() or dt)
   and (where == 3 or (where == 2 and (real == 3 or real == 4)) or (where == 1 and real == 4)) then
   local pat, ticks = dPat:get(), c.packet or 0
   local active
   if pat == 1 then active = (c.chokedcommands or 0) == 0 or ticks % 3 == 0
   elseif pat == 2 then active = ticks % 6 < 2
   elseif pat == 3 then active = ticks % 11 < 3
   else active = rnd > 0.4 end
   if active then
    yaw = facing + dYaw:get() * phase + rnd * dChaos:get() * 0.6
    pitch = utils.clamp(dPitch:get() + rnd * dChaos:get() * 0.25, -89, 89)
    side, amount = -side, 58
   end
  end

  c.yaw = utils.normalize_yaw(yaw)
  if pitch then c.pitch = pitch end
  c.desync_amount = utils.clamp(amount, 0, 58)
  c.desync_side = side
  ST.side = side
  ST.aa.c = c.chokedcommands or 0
  ST.aa.fs, ST.aa.ab, ST.aa.amt = ST.fs, ST.ab_cnt, c.desync_amount

  if CFG.aa_fl and not (ex and (dt or ex.hide_shots == true or ex.fake_duck == true)) then
   local v = variance:get()
   local limit = utils.clamp(CFG.aa_fll + math.floor(rnd * v + 0.5), 1, 15)
   local send = (c.chokedcommands or 0) >= limit
   c.send_packet, c.choke = send, not send
  end
 end)
end

-- последним: запоминаем, какой десинк реально выставлен (для индикатора)
client.set_event_callback('anti_aim', function(c)
 if ST.standby then return end
 ST.ind_at = globals.realtime()
 ST.ind_amt = c.desync_amount or 0
 ST.ind_side = c.desync_side or 1
end)

do
 local function scout_in_air()
  return not ST.standby and CFG.rg_en and CFG.js_en and CACHE.wc == 'scout' and CACHE.air
 end
 client.set_event_callback('rage_config', function(c)
  if not scout_in_air() then return end
  c.hitchance = CFG.js_hc
  c.autoStop = false
 end)
 client.set_event_callback('setup_command', function(cmd)
  if not scout_in_air() then return end
  local brake = (CFG.js_mode == 1 and CFG.js_key)
   or (CFG.js_mode == 2 and math.abs(CACHE.vy) < 60 and bit.band(cmd.buttons or 0, C.in_jump) == 0)
  if brake then cmd.forwardmove, cmd.sidemove = 0, 0 end
 end)
end
