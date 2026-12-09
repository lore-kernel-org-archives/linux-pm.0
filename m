Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802344;
	b=yH0eHep3wg+vpQUo5TofJ3XXRAN0buPz8bBEWXNggt+j2MFfj9vbeZbQP/LwZ7Zt6tK/
	 xMC5R5B/QPn1JEQMTuxJ72W+elDOlgwqgZ9PH1uVJfiR6xshnTICjVbILUpW6QBTgGisr
	 ZYKha+E81WCckNt2UEG65dnc4Za4O1jrmVFkgYGjTex1DimjXeQsVFEwIWI4OnYG/iHWK
	 xoYe0lvt/s6Io/YZp4pMeAlITOZCxCOdKvKdCCPfIh+XbjJ5227mENfDgoIkEpJvs7wad
	 Qm3cj+7qUycAMsqOJ73BdnWzeYXry4smVMCM6rxZDzG4XBWjlnHb0gCxkJC+vtallDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802344;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QBQyMVGu4gUVIXZbteYpQwtzCMcTBgytHIfHDiHZ8iU=;
	b=I01RCIOT06gUNphUPoOmYshrI/sUN86nW0npvccZvcQe+p0+TJxPlj2J1Z+ArBZKoL6L
	 Pq485ZzCS2fQ3n33qtI405S8hfXnEdWXkY64Tc+3atRq8SrgY4rFJFL9fWEqwcrLt03nl
	 MM15f1zmSqLT780wiW71aYrfcVlfnaHWE2YxMrogOx8GVDFJA0uvzgE4XgYqTqb7wjaNk
	 o8hTBgmQbp3ZMi3adid8PEx32nNhH8DhxPTW72c+a++ZXAslEVfLz/nvlNGrKkxMeIo4l
	 xmvAxcPcdeG9BGSpFABa/pylMrzPQFvXdhJUKNy+uaPMkAVWalhXrJCy/0pfJPgd4IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9AkC7LX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50C0D606A334;
	Wed,  9 Dec 2026 07:45:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9AkC7LX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 157B31F0092B;
	Wed,  9 Dec 2026 07:45:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796802344;
	bh=QBQyMVGu4gUVIXZbteYpQwtzCMcTBgytHIfHDiHZ8iU=;
	h=From:Date:Subject:To:Cc;
	b=J9AkC7LX9j21Dh9kEKRp47aUqdk2QchFkAPLXxI8Fu/b37AdVPbkrvSHEx9nlJrOl
	 SU9R9Yd+orRvr3iHpOnf0XYkICyR/SFNp6gIqsiiJ/qWYzAq8hAC8aKV4/YyjY7A49
	 8aemNOQ4Zx3ToTEiIhqiXuaeoutU/7mY11kGY3YYd2CYheq43YXke2qTMu/NU+ErOH
	 lp0nK8DTyIYHzON5mGlAAY8Ohrd5VJZ9kKXT2TQjuDBy+ZUDXtoMODol1LJ7HPdAK2
	 7fXYqx5MZ4mOk8T0Mix1TSy94H1a07WPWaT9JlaYbTHii2ZNmSMiYdGGe0rU438Udy
	 Z3/Lb47Apl2Kg==
From: Yixun Lan <dlan@kernel.org>
Date: Wed, 09 Dec 2026 07:44:36 +0000
Subject: [PATCH v2] pmdomain: core: connect consumer with supplier via
 device link
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-01-pm-device-link-v2-1-283d01c154b0@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr2Jm7ZhOUaSuvIdhgXSAESykRaIh3
 N2Ce5cvef/9GQJ74QCX3QyeJwnSuwh6v4OyKVzNKDYyaKVTItKoCIcn2qiWjJ24Fk1lrar4ZIq
 jgbgbPFfy3pq3/MfhdX9wOa6h1WgkjL3/bKcTrd6//kRImJlEs8pSnZyza8vecXfofQ35sixfR
 QblF8UAAAA=
X-Change-ID: 20261112-01-pm-device-link-9fdd0fe59a49
To: Ulf Hansson <ulfh@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Icenowy Zheng <uwu@icenowy.me>, linux-pm@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev, Yixun Lan <dlan@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5390; i=dlan@kernel.org;
 h=from:subject:message-id; bh=xHIvle5WDnfeBfXNLWGHvi1JZsxFFuWnzH7w5XmhfeU=;
 b=owEB6QIW/ZANAwAKATGq6kdZTbvtAcsmYgBrGQcDQ+26s/mH1bOZBDKvv6joOJF2sEyddWzLn
 dR5oQVoqESJAq8EAAEKAJkWIQS1urjJwxtxFWcCI9wxqupHWU277QUCaxkHAxsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDJfFIAAAAAALgAoaXNzdWVyLWZwckBub3RhdGlvbnMub3BlbnBncC5
 maWZ0aGhvcnNlbWFuLm5ldEI1QkFCOEM5QzMxQjcxMTU2NzAyMjNEQzMxQUFFQTQ3NTk0REJCRU
 QACgkQMarqR1lNu+0qWhAAiCKBzjp6lZXPWelP5qE9p8HTINzQpwFgBOnASo+QNC+tudFM9WlMY
 mIn7YzhvykjUByxqhhNGEl2YiuU7IfbIewn7rNofQUhGPxup0Unxo1250LbHxHzo59OGToTI9Mv
 oYMMw/sywmN76eM+9lRiGVgSYX2Jl1RlaIA/Ls1ZZdtitxJ1pxbM8Rr+LUDXeS/gTjijpkM9X8v
 BQIrXvjgUqutxWdGUTJl+HDUhwcXbnaahR7XFi+pWvrRN5r6HnuqKHOISEGMWKu5MDrX4JegpPK
 FWyywKyabAlBrWJz/3TdiDwGvMgMSkCf0blFVk53OzZ0/xK4MEOas4ru80j2N5RiTxoW1FdLCjW
 PGk/VZz20uQPRjZ2fNSzzf1gD1qGV9p8CabbuZAoSuNdq7zzeLK+FnL4UeHhTg5Cg07qYadr5lW
 yI50yB+6Se+VLf+fkSdnbnAiBCCXZcabqcSkpeIb0SsUKbLNQx99ZErk7SAW0wkq7ltGvo/319m
 Q0Bu6gYNto3OhkzkFbcEzkLj/ZlIJA0/GDcTWC8nUmmWNM6uqEph4Lg+JLePL2QbyUoxKXrtPGe
 +7IhBZcv6RI9kxx/YJ/9hvkMgeOOIi4HlCY3pC3+orQodkNbqV/51f+4Jl47ZKMaw7/+c57qzJN
 RmzwzRX8UAHncBca9wPmhstVrXqzi4=
X-Developer-Key: i=dlan@kernel.org; a=openpgp;
 fpr=50B03A1A5CBCD33576EF8CD7920C0DBCAABEFD55

Connect downstream Power Domain consumer with the supplier through
the device link API, So when the pmdomain driver is unloaded or unbinded,
the consumer can be automatically notified and purged gracefully.

Signed-off-by: Yixun Lan <dlan@kernel.org>
---
The power domain drivers under pmdomain subystem suffer fom
the problem that unable to notify the downstream consumer with
module unload or unlink event, left with stale sysfs interface.
 Curently, the solution is a) use builtin_platform_driver() API
to disable the module unloading b) adding suppress_bind_attrs flag
to disable the unlink interface, which prevent it from being 
triggered from user space.

Take spacemit K3 platform [1] for example, without this patch,
Removing spacemit_pm_domains module will trigger a failure to
remove power domain, access pm_genpd_summary will result an
kernel oops, See detail log below

domain                          status          children        performance
    /device                         runtime status                  managed by
------------------------------------------------------------------------------
lcd1                            on                              0
    cac88000.dp                     unsupported                 0           SW
lcd0                            off-0                           0
audio                           on                              0
gpu                             on                              0
    cac00000.gpu                    active                      0           SW
vpu                             off-0                           0

gpu  lcd1  pm_genpd_summary

(gpu and lcd1 isn't clean up)

[  181.353671] spacemit_pm_domains spacemit_ccu.k3-apmu-pmdomain.3: failed to remove domain gpu: -16 - state may be inconsistent
[  181.353889] PM: genpd_remove: unable to remove lcd1
[  181.353896] spacemit_pm_domains spacemit_ccu.k3-apmu-pmdomain.3: failed to remove domain lcd1: -16 - state may be inconsistent

[  206.228045] CPU: 5 UID: 0 PID: 2560 Comm: cat Not tainted 7.3.0-rc12 #81 PREEMPTLAZY
[  206.238002] Hardware name: SpacemiT K3 Pico-ITX (DT)
[  206.243027] epc : summary_show+0xaa/0x308
[  206.247081]  ra : summary_show+0x264/0x308
[  206.251224] epc : ffffffff809f50fa ra : ffffffff809f52b4 sp : ffffffc601273a80
[  206.258542]  gp : ffffffff82333b98 tp : ffffffd601d5ec80 t0 : ffffffff80026b38
[  206.265859]  t1 : ffffffd6092d3cb0 t2 : ffffffff81601810 s0 : ffffffc601273b10
[  206.273177]  s1 : ffffffd601b92470 a0 : ffffffd601b92588 a1 : 000000000000000a
[  206.280494]  a2 : ffffffd609ae8000 a3 : 0000000000000000 a4 : ffffffd601d5ec80
[  206.287811]  a5 : 0000000000000000 a6 : ffffffffffffe000 a7 : 0000000000000000
[  206.295128]  s2 : ffffffd6092d3cb0 s3 : ffffffd601b92470 s4 : ffffffd601b94040
[  206.302447]  s5 : 0000000000000000 s6 : 0000000000000003 s7 : ffffffff8221e3a8
[  206.309764]  s8 : 0000000000000001 s9 : ffffffff8172b8c8 s10: 0000000000000004
[  206.317082]  s11: 0000000000000000 t3 : 000000000000017a t4 : 0000000000000002
[  206.324399]  t5 : 0000000000000000 t6 : ffffffd609ae7178 ssp : 0000000000000000
[  206.331804] status: 0000000200000120 badaddr: 0000000000000010 cause: 000000000000000d
[  206.339829] [<ffffffff809f50fa>] summary_show+0xaa/0x308
[  206.345206] [<ffffffff804b67f8>] seq_read_iter+0xe0/0x390
[  206.350671] [<ffffffff804b6b86>] seq_read+0xde/0x158
[  206.355697] [<ffffffff8063dee4>] full_proxy_read+0x54/0x88
[  206.361250] [<ffffffff8047a03e>] vfs_read+0xae/0x380
[  206.366275] [<ffffffff8047adc2>] ksys_read+0x6a/0xf0
[  206.371301] [<ffffffff8047ae68>] __riscv_sys_read+0x20/0x30
[  206.376944] [<ffffffff8101fa6a>] do_trap_ecall_u+0x19a/0x518
[  206.382674] [<ffffffff81033acc>] handle_exception+0x16c/0x178
[  206.388503] Code: 0a13 c00a 4c05 4b0d 3783 540a 3823 f804 3423 f804 (6b9c) 8552
[  206.396050] ---[ end trace 0000000000000000 ]---
Segmentation fault         cat /sys/kernel/debug/pm_genpd/pm_genpd_summary

====================================================================================

With this patch applied, either unload the module or trigger an
unbind operation, the downstream gpu, lcd1 will exit gracefully

or

domain                          status          children        performance
    /device                         runtime status                  managed by
------------------------------------------------------------------------------

Link: https://patch.msgid.link/20261108-04-k3-pm-support-v3-0-b9dc0857039b@kernel.org [1]
---
Changes in v2:
- use base_dev, as dev may be the virtual device
- Link to v1: https://patch.msgid.link/20261112-01-pm-device-link-v1-1-8932e0862378@kernel.org
---
 drivers/pmdomain/core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index 964e44c2f78f..cca82ad7a154 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -3543,6 +3543,8 @@ static int __genpd_dev_pm_attach(struct device *dev, struct device *base_dev,
 		return -EPROBE_DEFER;
 	}
 
+	device_link_add(base_dev, &pd->dev, DL_FLAG_AUTOREMOVE_CONSUMER);
+
 	return 1;
 
 err:

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261112-01-pm-device-link-9fdd0fe59a49

Best regards,
--  
Yixun Lan <dlan@kernel.org>

