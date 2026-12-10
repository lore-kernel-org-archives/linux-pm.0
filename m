Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918486;
	b=rM5CORjN3ApousUg479ivaGINAo/JIoprIEm6WVTX8nprLhvPDSN13M43MKydmwhiwld
	 DSlucUr9BE7iyZjK4txJOLAb25iej5zfJB1DCK608npFlyYeMm6fkF5YdwwEwf9GiAn4V
	 LV8cO56UTigegxtpjAtszxZ283e/YD9VCZqzM5HRpU/HbROUwPvfG3qn5lmAnEcGdBK8U
	 Gxd2NByQ1TzLaSl+XE43McrWJ+ISbKK+UmSGtLXkzVwplnenfg06OVayr2mDevVhdZ8DV
	 I7vit9RLFHoay69wQGE9/bzykpmH/ssRCbPXMu2TdJwG7mVBP87tzPgjoyR6V1fC/PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918486;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=flKkgsnWm60yo9t3yZQzEAglWoqR2UL/8Fn+nk08H2c=;
	b=ykGM62Vv7kIS9weMsZaaA0uW52bdA9o/ZNkQoszYVqP41AYNwG8JbzSLFeZdZgtbBFdz
	 XJOR4POWkYnKhyUcXw3F16J2xkX7eImkf6mwpyOHbmSRkxzed6ts0sN2wYrBnm81cY3Kl
	 Qm4fxV0v4YpFvCg4ASqAhETZM4PkmZo5pVtUVRwHzPEsQBnjEl66yomXe5dpPXAmTyObj
	 rUFgNIwjqi+9yS/ueMOFEEPKbo5R3cEbz8I2dmp5aQY5OBzB3GNthEdOzfG+ydTMPi1B7
	 TxgNJDhzSGOAU1r181tIs3443ewLOL43SDm+nZxdN3AMF09vctNj2MOi1BOL/lBkjkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CbPHRcis;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=LwTGjp2J;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F64F606A31A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 16:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F64F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CbPHRcis;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=LwTGjp2J
Date: Thu, 10 Dec 2026 16:01:23 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796918485;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=flKkgsnWm60yo9t3yZQzEAglWoqR2UL/8Fn+nk08H2c=;
	b=CbPHRcis4suLyMH7k6VJ5ziozIyeZ6WSHt+tEqtmXdgkInexGFljCtEMY6awkoF3ZUBAGg
	gBS2a/VKdWvmnImpbCex87/KVDtjv22Lh2PymbsgDlBtwLJQo29xd//1LI8ZBq7E5bwlFc
	dv6zljGhCvSs0Fv6pLsqEYzAO3dEGqq0C9VjRP14gEXmPZWbPLITmiaTn0PlXYA3HE3N2v
	PdjpB+kp0jVu9HM+UvSR+Kj5xVoLZ0DaH2vgE7SXHP4K9r0jd1gBsj6gZUNR6/kpQl5XTj
	1UN+wQPdS7UVWEXeJopANleSIx6BGiaGr3tP4fNg1TUJeZhQONHs8oYKKCosLA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796918485;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=flKkgsnWm60yo9t3yZQzEAglWoqR2UL/8Fn+nk08H2c=;
	b=LwTGjp2JTaLLbZvAWPQo0RcCDYXCrFPsHagXgSoNgy8cWxUYcPsOhnL0d0E9YQBopSDw33
	YVDpKRHIi31lZTDA==
From: "thermal-bot for Xiong Xin" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] PM: hibernate: reset
 clean_pages_on_read after load_image()
Cc: Sashiko <sashiko-bot@kernel.org>, Xiong Xin <xiongxin@kylinos.cn>,
 "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, daniel.lezcano@kernel.org
In-Reply-To: <20261116034619.36218-2-xiongxin@kylinos.cn>
References: <20261116034619.36218-2-xiongxin@kylinos.cn>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179691848310.3153827.8948265498160992313.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     c11d696f28bfc8b3044fd3d5289c320a3d4f357f
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//c11d696f28bfc8b3044fd3d5289c320a3d4f357f
Author:        Xiong Xin <xiongxin@kylinos.cn>
AuthorDate:    Mon, 16 Nov 2026 11:46:16 +08:00
Committer:     Rafael J. Wysocki <rafael.j.wysocki@intel.com>
CommitterDate: Fri, 20 Nov 2026 18:39:15 +01:00

PM: hibernate: reset clean_pages_on_read after load_image()

load_image() sets clean_pages_on_read but nothing clears it.  If a
nocompress resume attempt fails and a compressed resume follows in the
same boot, the stale flag makes hib_end_io() call flush_icache_range()
from interrupt context for the reused ring pages of
load_compressed_image(), triggering the WARN_ON_ONCE(!in_task()) in
smp_call_function() on ARM64.

Reset the flag before load_image() returns, so that it cannot leak
into a later compressed resume.

Also clear it once the load is known to have failed, so that the bios
still in flight do not trigger the same interrupt-context flush during
the final drain.

Fixes: f6cf0545ec69 ("PM / Hibernate: Call flush_icache_range() on pages rest=
ored in-place")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20260926032416.467937-1-xiongxin%40kylin=
os.cn
Signed-off-by: Xiong Xin <xiongxin@kylinos.cn>
Link: https://patch.msgid.link/20261116034619.36218-2-xiongxin@kylinos.cn
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
---
 kernel/power/swap.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/power/swap.c b/kernel/power/swap.c
index 49b3da8..63dc6ff 100644
--- a/kernel/power/swap.c
+++ b/kernel/power/swap.c
@@ -1125,6 +1125,9 @@ static int load_image(struct swap_map_handle *handle,
 				nr_pages / m * 10);
 		nr_pages++;
 	}
+	/* Stop flushing pages on load failure. */
+	if (ret < 0)
+		clean_pages_on_read =3D false;
 	err2 =3D hib_wait_io(&hb);
 	hib_finish_batch(&hb);
 	stop =3D ktime_get();
@@ -1137,6 +1140,7 @@ static int load_image(struct swap_map_handle *handle,
 			ret =3D -ENODATA;
 	}
 	swsusp_show_speed(start, stop, nr_to_read, "Read");
+	clean_pages_on_read =3D false;
 	return ret;
 }
=20
