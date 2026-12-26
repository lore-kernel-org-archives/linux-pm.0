Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.59
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798307189;
	b=1lnXVrs19IHH02EC4V7jHGipmx3BKjkpbrp4yUezoTJ8iOTghTwtFClnxKe/ZB9OBs0O
	 xUPMI1WAtbNXmIfOtPd8ejPUhdusL/C/uabYGrGRQtgKrFyGO1ujMtcgcx5RMm1JnVbpc
	 WfoZc+g2bGeDmYtVwYWJlBVCfTwtdA08D9Lm2pDcRDmXlv1atYQViNbmNXRHqheSa0oc6
	 1QCJ7oaha5isXIRvIXhzMXPCxY90lf9LBcT6eDlpiUSX4k7quZ0EJAkun+QMx53Oo4Ivn
	 wIl/uLGaJSl5df+7isunN0A58XBBoyCwcxv6bvimQF95JUSxObf4kIYsRd0/t5ACBYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798307189;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Cc:Subject:
	 Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:
	 Feedback-ID:X-SES-Outgoing;
	bh=am1vXtZI1E5PmV3O6QI9jTTzJiIQB9M4Yi/la9/j/HA=;
	b=Z36d1y8GLFhJoq8ZgdIpw/s/2R8pEp6U+YoTpVwyQ2HXO0R+DBk94deUP6ENv2ynuzBj
	 +fcQuPGe8J9kovlLf+ByMArnfnGsPeZncJOFeHla8F6K0G2REGG+56Dmy9UVoWTn0mWbY
	 kSIHJQdWsLAE30V4q6l9Uv9BuDH/n0+dGkTvoOx9IJdR65R4TpOUVFWT5DchDnPjiasJo
	 dfVgxcIFK7VzdkJuSFJtznKlkqvJprP4++CL8WU2ewQnDlroDrhd7MC8tbyrbAyOmauW2
	 EqKox5UTi1meb0HcQWytxeT5PVigwlSAJ97sKQXYzLTz+9dEDSKEheE2SqPk0EhHm6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lunation.studio;
	spf=pass smtp.mailfrom=send.lunation.studio;
	dkim=pass header.d=lunation.studio header.i=@lunation.studio header.a=rsa-sha256 header.s=resend header.b=AuJ1zB8l;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=JIgiAW82;
	arc=none smtp.remote-ip=23.251.234.59
Received: from e234-59.smtp-out.ap-northeast-1.amazonses.com (e234-59.smtp-out.ap-northeast-1.amazonses.com [23.251.234.59])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C904606A31A;
	Sat, 26 Dec 2026 17:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C904606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lunation.studio
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.lunation.studio
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lunation.studio header.i=@lunation.studio header.a=rsa-sha256 header.s=resend header.b=AuJ1zB8l;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=JIgiAW82
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=lunation.studio; t=1798307187;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=gNl8pf0X6BXG9ujCE4rxo5okRSVCkcB1BcY3YrEtcwk=;
	b=AuJ1zB8lg8qk+NRhWgj1yKF/jCMr8JbsNKwVNDrY5LGUQVGN1BFSOtsWgFgSVpNr
	G1Lb6DFhQiIs7ggwLM7IANjdAarTvb6+Kn2AL8+3Zra/0i8MN+jDIkThy4aoNxyGwFS
	kpfoFURxGw8BtUL7gc/zpbiydm2PVWjjJ78sgtww=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1798307187;
	h=From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=gNl8pf0X6BXG9ujCE4rxo5okRSVCkcB1BcY3YrEtcwk=;
	b=JIgiAW82T9lV0Wv7xCpTdU++oBspsBIAl/tn0/0/4koLcTR+D2cW/P+WPZiAlUuH
	l3i7hCIjFfrRAYyAj/z8JjVKpbeKOYuRFvu9549sCNN2rQYm5xW5Pc+csesI3/TKpFH
	DRROHKc2Os/Lo2mak5dn5MoD6L2UvDhUu/4rN8CM=
From: Hakana Shiomi <hakana@lunation.studio>
To: rafael@kernel.org, daniel.lezcano@kernel.org
Cc: stable@vger.kernel.org, rui.zhang@intel.com, lukasz.luba@arm.com, 
	linux-pm@vger.kernel.org
Subject: [PATCH] thermal: core: Free user thresholds after the last zone
 reference is gone
Message-ID: <010601a2b37609b7-634fbba5-4f44-486f-a0b1-f07633a97e9d-000000@ap-northeast-1.amazonses.com>
Content-Transfer-Encoding: quoted-printable
Date: Sat, 26 Dec 2026 17:46:27 +0000
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.ap-northeast-1.5s3LUivQcKxw39YuGWUhLwgUYmgp2ZgpsuqlW0EYDcrAa3wJLWvT6iHvgUkgap+x+0eF/sqKYiGHPSbmn0SvSATEUcZKTWHjBWrQehRvrhN1ZG631LF7l1PLGbbgIo9/p7cmZrKFGmyLPXqWhFEH8fgBflTfHjHsGs03dc7+r2tyLbOrqW43u8joCiNMZQIZ:1.ap-northeast-1.DTXDV/V9GPBWozcllKo8innbNB2qs2O/3F8XZSzd9ZM=:AmazonSES
X-SES-Outgoing: 2026.12.26-23.251.234.59

thermal_zone_device_unregister() frees the user thresholds before it waits
for the remaining references to the thermal zone to go away.

The netlink threshold commands look the zone up, which takes a reference,
and then lock it to use tz->user_thresholds. A command that looked the zone
up before it was removed from the list can still run while the zone is
being unregistered, for example when a thermal driver is unbound.

If it runs while thermal_thresholds_exit() frees the thresholds, which
happens without the zone lock, the list gets corrupted and freed memory can
be used. If it runs after that, a threshold that it adds is never freed.

With a stress test, CONFIG_DEBUG_LIST and KASAN report on v7.4 (trimmed):

  list_del corruption, fff0000005174980->prev is NULL
  BUG: KASAN: slab-use-after-free in __list_del_entry_valid_or_report+0x88/=
0x1d8
  Read of size 8 at addr fff0000005174980 by task init/1
  Call trace:
   __list_del_entry_valid_or_report+0x88/0x1d8
   thermal_thresholds_exit+0x90/0x13c
   thermal_zone_device_unregister+0x1=
8c/0x248
  Allocated by task 64:
   thermal_thresholds_add+0x13c/0x328
   thermal_genl_cmd_threshold_add+0x108/0x1b8
   thermal_genl_cmd_doit+0x11=
8/0x30c
  Freed by task 1:
   thermal_thresholds_exit+0x64/0x13c
   thermal_zone_device_unregister+0x18c/0x248

The first line shows the =
race: the list changed while it was being freed.
list_del() then left the =
damaged entry on the list, which led to the
use-after-free in the same task=
.

Free the thresholds after wait_for_completion() instead. At that point =
no
reference is left, and no new one can be taken because the zone is not =
in
the list any more, so nothing else can access the thresholds. The zone =
lock
is not needed there, and thermal_zone_device_release() has already
destroyed it.

An AI coding assistant found the race and wrote this fix.

Fixes: 1773572863c4 ("thermal: netlink: Add the commands and the events for=
 the thresholds")
Cc: stable@vger.kernel.org
Signed-off-by: Hakana Shiomi =
<hakana@lunation.studio>
---
Daniel, your cover letter from 24 December [1]=
 mentions this problem as one
to handle separately. I saw that you asked to=
 ignore that mail. If you
already have a fix, please ignore this patch. I =
can run the same test on
yours.

Testing: v7.4 on arm64 in QEMU (emulated, =
4 CPUs) with KASAN, DEBUG_LIST,
PROVE_LOCKING and kmemleak. Test code built=
 into the kernel registered and
unregistered a zone in a loop while other =
tasks added thresholds. All 16
runs in this table used the same settings:

  v7.4:             5 of 8 runs failed (3 with list corruption,
                    2 with leaked thresholds only)
  v7.4 + this fix:  0 of=
 8 runs failed, no lockdep reports

Three more runs without the fix, with =
other settings, did not fail. With
test-only delays after the zone lookup =
in the netlink code and in the loop
that frees the thresholds, 2 of 2 runs =
failed without the fix and 0 of 3
with it.

Not tested on real hardware or =
on other architectures. The fix also applies
to 7.3.11 and 6.18.71, but I =
did not run it there. 6.12 and older do not
have this code. I can send the =
test code to the maintainers in private.

Tool usage: Claude Code with the =
Claude Opus 5.6 model found the race while
it was checking a 6.18-based =
tree for missing thermal fixes. It also wrote
the fix, the changelog and =
the test code, and ran the tests. The requests
were to look for missing =
fixes, and then to reproduce this race on
mainline, fix it and test the fix=
.

[1] https://lore.kernel.org/linux-pm/20261224091139.193182-1-daniel.=
lezcano@oss.qualcomm.com/

 drivers/thermal/thermal_core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git =
a/drivers/thermal/thermal_core.c b/drivers/thermal/thermal_core.c
index e8d4da0ae..5ee81cd7a 100644
--- a/drivers/thermal/thermal_core.c
+++ b/drivers/thermal/thermal_core.c
@@ -1641,7 +1641,6 @@ void =
thermal_zone_device_unregister(struct thermal_zone_device *tz)
=20
 	cancel_delayed_work_sync(&tz->poll_queue);
=20
-	thermal_thresholds_exit(=
tz);
 	thermal_remove_hwmon_sysfs(tz);
=20
 	device_del(&tz->device);
@@ -1651,6 +1650,9 @@ void thermal_zone_device_unregister(struct =
thermal_zone_device *tz)
=20
 	wait_for_completion(&tz->removal);
=20
+	/* The last reference is gone, so nothing else can use the list now. */
+	thermal_thresholds_exit(tz);
+
 	ida_free(&thermal_tz_ida, tz->id);
=20
 	kfree(tz->tzp);

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
--=20
2.43.0

