Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631638;
	b=xmOc+MwIRgUGeZHyICPI5GW7inoFioZHeVQeTVpAhlby2gb4bOnD0VSZjRCeepyelSyM
	 2HgdKCZont2tkUsGgyGXedDPDNx87qx+4qwdYokEbAg8bUVIj0WQbCCMe/w7zn90vf+nY
	 YR0Zc6OearqGusAIG1M8vpwavaun0XWaGYfsRcPgmlU3WsRA8fsgDrVJ1ru61TMDCD6pG
	 8jg4LBr0g0p0ZNgM++y0PDMFDy6X55NvWDWxsqoQFx0ov4yn1uOzhBe1frFfa/BE4Mb75
	 CmDju1e8yJDd3RJF6L/acw+OkMrBZaL2MYRzQGmG/7Vw0L/wqZtYAjApeXBPpjwW+bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hoKLd54iVs+x/NPKEfs3Sf0zVCM2KGXAgwoIkZzGDzM=;
	b=k/AGTalCTKqcqmoSvmd2HV1U8rfwGZRjek4ay2BNDpBe8XRaVVoQCK++GYFVudW0Ll35
	 FOh8aNmiM1JUzRgm3eCtsNk6Pbteua7M2dAuaQY/bFOa/zGd4R7zzEx4qQ5QTpwYNTKh7
	 YDX0rAPo06e+MQZPjwz3SrdIgXqVaoFIXjwEAGWmwEZ4a3uLPwkhgNVEziXEcXQGT67Ep
	 Cu8B16Ij03BS2+K5FHITI7W4z1It9FfFwFBemuHCMjs5sMDiDBm595vwPwG63Bx1xo8lr
	 OZf5dAV8WgEuvbtMSu0eGdJfa2AqCImFfHvHOMIpqXp1JuZRZIKYNRVF2sTicMFPGWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlkteQkj;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC50B606A321
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 08:20:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC50B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlkteQkj
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso20081915ad.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 00:20:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796631637; x=1797236437; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hoKLd54iVs+x/NPKEfs3Sf0zVCM2KGXAgwoIkZzGDzM=;
        b=qlkteQkj39ZDOBPuMLyJmU3HrQ0uzsDNwN3wh8auCoD/oAJohG/WdxSiRGWZOVdsYv
         2jzM74ATCasc1iwugPvmv7BFJVpmPtPRJQjN9f7wiS/QQWFy5PtF0+60S9Mey+yN/eIn
         OoUdaXbmPK7Vfrz1auZkFSlYQalarguE7N97qeI2uNL8NNo09rdTiVy7zhN333Q6LNhr
         9T0AihdVy7rrZ220cP2dEh/XDlTzjONw6lCxFliqQlB5kS6OKfnAvrBuBCsJP11TuuGP
         PzA16/LwZUsbkZzJqaZXW7uryNJYysSgPuLVrDXpMowRebzxKZaNlllzzcovw04or3Yq
         GhNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631637; x=1797236437;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hoKLd54iVs+x/NPKEfs3Sf0zVCM2KGXAgwoIkZzGDzM=;
        b=sb3KRzmEgsXdN2cbRzoD6bjQpBK36jEH05KzAMNiCo+Gs/bCcAgws4mkMoIqCTy0KE
         fupYJ4ACrXYlGaNWPRoCO2uYW0DGpsoYA+rXMLPt2sPOUcDP8ytVi1mc8/QcG+ra7PyQ
         IilkWsiIh8PWK0tY8Absa0ZmYYOzktuTUEB3uM5bBl4rsN4kenGTuORkl1s2ZKfft389
         GbtVxLpB3JcLktjSwacstm34cablZVByZj2+SgEvw1YkCW0FGXU4Ag/Zxo73PUQ/YZ4e
         AfhlZK4aXMaa1rFXQ9LzE7KY+Khbsm8NvPSnIHf2fjLGsm8fR9lnLoeMury70STyhU+F
         ji5g==
X-Forwarded-Encrypted: i=1; AL+hErGRIeACKmLA3Suun8geIOOXD3mbXdC1ESjvvTwn2jfLST6PLoqix37tkH9xJwDFhAnZgTimRAi8fg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE0s86537/qAfE9qN0wq/tT+AxFI+1AnlaNARSgapJcRdrP27YC
	Y3W9dTfj8Z99FjFguoDTqCPp0CLMcZsxclaRR7w4Qq7zUI1E6c4R9LTs
X-Gm-Gg: AZFdTZdbmELttROr9ntd1FYi5FVdV8X2mQIt6jV/I+SVISj3m/vIAEcwbJ9F30EpoRg
	IScYqovuU8Jl53FvFaeq4GFMoGmd0aGJfEjOLGwCwIG9oCVZ3Yx6roxh4K8r67qprUoarqwvzeM
	BYPF18imECUvrmzeoUDuYBFv8el1QnAhBbbWtgD7i1fgTiH3XnC1S4OGR1B3BBFRg1CyBa+2XUP
	EOK12IIH8RoQipmJSuYpWKA5QW9xqoApKfFDXjQyP1hu6pikxyeg918Hx6ssDN3HhxaWEakfTzQ
	D/t7W0eXspbtREEUR7EFO+TZnBQDvgm4B/HduzYVqJvlAbRrbsWtW+v1hzojP0cMExLjgl+sWwD
	wIgSU5x6PAqY088g05SWTEXuUOU8r8AxTOtaAaRI5IMyriHucm14mu5nRsddi4NI1Krl69EFjPb
	cTkgsx0rhfA+J4joFOctyAAVP6EbDCRpKu1dvk5/nSWMWdkeyqQqz1CPxo2Sp+j5KxPZVbwnX4L
	NGkLRp/ZVEN3tOqaT4sRP6aeiHMSrCoicej6hwhnGIIVWnPSKZatdmEeiD65SBpQmRZKHoN6Au3
	yjL5YQfWT6ONCG9dTJlb+cTvRyA9uJiNlJKrNA==
X-Received: by 2002:a17:902:e80d:b0:2e2:d3ef:125 with SMTP id d9443c01a7336-2f1ba05c5cbmr68484005ad.5.1796631636894;
        Mon, 07 Dec 2026 00:20:36 -0800 (PST)
Received: from rcar_v3_final.eml ([177.2.22.192])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm46004395ad.48.2026.12.07.00.20.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:20:36 -0800 (PST)
From: Wang Haoran <haoranwangsec@gmail.com>
To: =?utf-8?q?Niklas_S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: "Rafael J. Wysocki" <rafael@kernel.org>, Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>, Geert Uytterhoeven <geert+renesas@glider.be>, Magnus Damm <magnus.damm@gmail.com>, linux-renesas-soc@vger.kernel.org, linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] thermal/drivers/rcar_thermal: fail probe when no sensors are probed
Date: Mon, 07 Dec 2026 16:20:27 +0800
Message-ID: <179663162752.24100.13035726939700918674@gmail.com>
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
Content-Transfer-Encoding: 8bit

rcar_thermal_probe() returns success even when no sensor was probed,
leaving common->head empty. suspend and resume then call
list_first_entry() on the empty list, which returns a wild pointer into
struct rcar_thermal_common rather than NULL and crashes on every
suspend/resume cycle for a malformed DT node with no MEM resource.

Fail probe with -ENODEV when common->head is empty, and count the
sensors with list_count_nodes() instead of the loop variable.

This was found by static analysis and is compile-tested only.

Fixes: 1969d9dc2079e ("thermal: rcar_thermal: add r8a77995 support")
Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
---
v1: https://lore.kernel.org/r/20261026115018.3227372-1-lixicaicai@gmail.com
v2: completely rework the fix per Niklas Söderlund's review: fail probe
with -ENODEV when no sensors are probed instead of guarding
suspend/resume.
v3: check common->head with list_empty() and count the sensors with
list_count_nodes() instead of the loop variable.

 drivers/thermal/renesas/rcar_thermal.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/renesas/rcar_thermal.c b/drivers/thermal/renesas/rcar_thermal.c
index af6d09a75bb6..d0695325703f 100644
--- a/drivers/thermal/renesas/rcar_thermal.c
+++ b/drivers/thermal/renesas/rcar_thermal.c
@@ -517,7 +517,13 @@ static int rcar_thermal_probe(struct platform_device *pdev)
 	if (common->base && enr_bits)
 		rcar_thermal_common_write(common, ENR, enr_bits);

-	dev_info(dev, "%d sensor probed\n", i);
+	if (list_empty(&common->head)) {
+		dev_err(dev, "no thermal sensor probed\n");
+		ret = -ENODEV;
+		goto error_unregister;
+	}
+
+	dev_info(dev, "%zu sensor probed\n", list_count_nodes(&common->head));

 	return 0;
