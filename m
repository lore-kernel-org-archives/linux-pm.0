Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903853;
	b=u7YbnqFeH9gziWTNf+zZr204cqBH69PnhoouvyWfsBonSVrpM/OXfIR/L4ERVF2HzN5R
	 vunwIGDBBvLsFG9E0Ly7QWgRmX73XcaV6svjj44Kv2DHFaK2umy0McLYY2CRFFm7Kva43
	 3ES5f4CAGBc+wGm4WhPWr3GsNrZD3B2s/gvKumBsp3YJDFeXkWqQhBqQwvtB1RpCa61yl
	 Myj0ZU1wZ5q56Aaf7l4eWnlIjfzwLMNfMJ1zClsYwOtGPIw48b/fPr40foV7/oyR3eKwV
	 c6Cn6Hr853FlnqFGg6+ZeaOiqGy64FLlE4XOJV2CFccVgUvdMawMF62UJTjFQehiBmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903853;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=MIJM83asmtvm3U6EAvVtvcbEnW9w+3q5Lj5Zc70R1jA=;
	b=S1vNp88S0zeROYxORKXIHbRtTc6TDHB0yOJTDg9ZGpY0hCNNmfnZW3qQps5UqUOUKzAU
	 oCpjespIK1ePlVOIImjpuHMz/C64cGMZC/ZR257GENvu6TeNki03SQ5UgvStx86+Jic18
	 dzmW8bS4o1MvJIpNdAH4c08EbirTkP3ivIHV4DEX5xmfTApSn5ltkAR3Sjx4lrL43KNFY
	 2e5h/mZKtZIkXuKBe6D8Kd4YwgT7kjYMS8xloZAeJ3J7xSj+a0tXvn53huEA2GUpDQwOz
	 rm2PNfOF+S8SW1G3m19y/5S0lBokXg3drfJXykxcR/GMh3cB8hWO9m9H6cQctEK7Z0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xhibIQvV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="l+0E/9hE";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E319606A323
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E319606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=xhibIQvV;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=l+0E/9hE
Date: Thu, 10 Dec 2026 11:57:29 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903850;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MIJM83asmtvm3U6EAvVtvcbEnW9w+3q5Lj5Zc70R1jA=;
	b=xhibIQvVdCaN00XKIe6dufGqHhcMefPIRx0llzBdionduaE8KSf6lfDlpoLwP8Nyq3VTae
	s1KAMCJpy2yt+3dMIPtm9SYUqE6bepzYNXCz8knfE4XniiLe99ReC7GlvuZeVYANTg2L1z
	eKmgoQnIoFINIBUh80q2kTmhK2IFFNF9+B5VgRZUWu3LT0A5kUgf3/AhZBRHoxcqS0E7hf
	UuGhQG2K93htTXSTH2r3KuXtRTY/6GQ/F1raeTUHa5uI91n87ocj9JiyJpw1MvK5I6WFHC
	+EEvI3szZuMsUGNZjfe7eE/h52ERgdccfLB0kqinHyNp82GMG8OqvPQeMoceYA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903850;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MIJM83asmtvm3U6EAvVtvcbEnW9w+3q5Lj5Zc70R1jA=;
	b=l+0E/9hEbD/Rp0zigkHlRnOHdNc4tZDbKekAsW7JvdCgPGlvyQEvKYWGwJH8zSnoz+ozJS
	xmxDJcW+3hMgOvCQ==
From: "thermal-bot for Daniel Lezcano" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] dt-bindings: thermal: Use signed
 integers for coefficients
Cc: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Lukasz Luba <lukasz.luba@arm.com>
In-Reply-To: <20261103214357.2700244-1-daniel.lezcano@oss.qualcomm.com>
References: <20261103214357.2700244-1-daniel.lezcano@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690384914.2286038.1128529173598783653.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     230cf33444d2ecd29462be6d705f5abb02a79ba0
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//230cf33444d2ecd29462be6d705f5abb02a79ba0
Author:        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
AuthorDate:    Tue, 03 Nov 2026 22:43:57 +01:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:18:05 +01:00

dt-bindings: thermal: Use signed integers for coefficients

The coefficients property describes the coefficients of a linear
equation used to derive a thermal zone temperature. Both the slope
and the constant offset can be negative, and the thermal core stores
them as signed integers.

Existing Device Trees already rely on signed values. OMAP4460 uses
an offset of -9301, while OMAP5 uses offsets of -1791 and -2992.
Broadcom platforms also use negative slopes. Declaring the property
as uint32-array does not represent these values correctly.

Change the property type to int32-array so schema validation decodes
the cells as signed 32-bit integers, matching their intended meaning
and the thermal implementation. The cell width and binary encoding
remain unchanged, preserving compatibility with existing Device
Trees.

Fixes: 1202a442a31f ("dt-bindings: thermal: Add yaml bindings for thermal zon=
es")
Signed-off-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Lukasz Luba <lukasz.luba@arm.com>
Link: https://patch.msgid.link/20261103214357.2700244-1-daniel.lezcano@oss.qu=
alcomm.com
---
 Documentation/devicetree/bindings/thermal/thermal-zones.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml b/D=
ocumentation/devicetree/bindings/thermal/thermal-zones.yaml
index 999ad40..72e4191 100644
--- a/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
+++ b/Documentation/devicetree/bindings/thermal/thermal-zones.yaml
@@ -101,7 +101,7 @@ patternProperties:
           thermal zone.
=20
       coefficients:
-        $ref: /schemas/types.yaml#/definitions/uint32-array
+        $ref: /schemas/types.yaml#/definitions/int32-array
         description:
           An array of integers containing the coefficients of a linear equat=
ion
           that binds all the sensors listed in this thermal zone.
