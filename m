Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665929;
	b=nqPDsj2gTM9JG09DxaIDVxMJmuaSaUwW3w8D/fyWx95BS2O191a9nn1snjlhHJ0LRn6F
	 +ZyD5d6H2c/eG7BLbA4hxOOfCQnXB6fhxNzLtJAv7Tl3tjposXyFdV00vsqggKrGv5Uce
	 uNj4trMPvwtCnYbLuDEh48nK4YU8N5/0t69GVU4DtmnIxAo0Gvj1aQ1rXULHPCSDv0Wxk
	 t9TtmEhW+K+f8ZcMeMkgAeBqn1Mj9g9owWo2f5/TjNdJTa/y1h4/G4yADsxmvbFHW2v+Y
	 bJSn9saBSFFMIQdpfJlNJJGWR1FmDI8F2sKPTUp4Sk5KGlNJtKMKDBOb5qvKWK7UwIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665929;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JmMbAru76i3/EAV08D1zHQqIy9AdABlMufjy77cw/JQ=;
	b=pYV1A9IsA/Ob9RVtQqxd5mcQGiP/HkSYGsiyV5cO7Rhk/Mv94Ka+OfwB3H4Kh3v5MU6A
	 bNlWXI6CNIOr2GbxYFLWAyY1iNpNPwMcTcygdfeGWpo6IJJqpGLaCSEq+uFPZiBs+nPxd
	 SnygrvlJrsHBeqiPY3RAXKXZUD0rsRyhtTE+6uAggvX9IiRtp6aFCGFoQw0vzm2oBOHLw
	 pfHRo6synzXun1w8pJQl8Iv0UM2B4Xd+c8nVdNi0ukBv+ijqRsGskCUU1+RzDpHB8VGC3
	 yQ1tuAKhl2AUbOIRc+fLzNqTTWIhyQrmffZftPnhjcGOoIZCXYwU7Odnsivy5cgZJBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lSlVPPYO;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB3A606A339
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 17:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB3A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lSlVPPYO
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-864199c81d2so602846a34.0
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 09:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796665928; x=1797270728; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JmMbAru76i3/EAV08D1zHQqIy9AdABlMufjy77cw/JQ=;
        b=lSlVPPYOvxoZi7QxB3LyERlU98x1kEDshze4Zr4JCpzSa2asCcA3KvMJ+60kUejzl9
         XdEUz3If6sYsLhrUH90sI7OaqVgU/Ts8gyaD1PxOR4n4fDLgyUCr3fQbbuDLlAumxazE
         0kwRZdj6F++6QUccnIZqLHgtpLkdlHJuCGAh7sDqXzXLg/wb5Dg18TnS02U4KTzJIQxV
         pcGUr7g3J+7C0UuHnDlBPHvwc0jdCjh3yT+72AwceXoLeOpeJpTMhpkptdhHyobVPp1K
         l1O7f+2S2x1mHv2kdQ6V8Ox7YC1LM9LywW+r2W6rhqRNKmYSm0YH8N+J6fJwNSthM/3D
         4Nrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665928; x=1797270728;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JmMbAru76i3/EAV08D1zHQqIy9AdABlMufjy77cw/JQ=;
        b=tT4OsppH7D39NlDOVKsl7f9YVcBJDb5wBYhqmTWl2DgIqpGRbpI4odrwSwsKhcoUnM
         pb7l9O/+Gwzfw4DqHzeKS+ZscTIEGLqADbzfUWjL3gVFfr4/p1zmeSTqlDO2RbJMbY85
         zsqSZtmA8luz2ZCnnet5STVRGQFQwjUlhlIuDHsvG8py+ksrWzS4zdiW07EhmOmqn9H7
         ximerZuO1pKGfPw2MMd3RINOFdIoWVvexyrfmNwX78FB2T9zdCYCcbGfF+IP+nnUGa9E
         TX2sokkgoW1NGCsg6EpU7uy+g/WRt5BJtXM2uZBoW/xJ1a+JU2WrfrsH5hBJG8Kqd5KP
         aP8Q==
X-Forwarded-Encrypted: i=1; AL+hErFN5NTxQfsdR0OvnlrB066iXp+GZ6Dkb3cPCC9kOop8LKvukHWL+kgJAd3i8D4ZGekjIJ0H53R1xA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+r8el4zrOuRr4kGlNj9UMLl3LCsRthNbd3o/7KzD8DtloEOLbH
	qYTxS7Iz4wk6Ufxt3IulgJ3SYrCVST5Z6AAns6Hl2P3f8FmydOgv0eqe
X-Gm-Gg: AZFdTZemRFnsHL7A+B2I4y0Jz51NmwGhce69Zs4ZiVyJBptqaMSRF8Tj3nZfd4HNAKM
	eGo3SjcsAcPBCKQYQAIuEAQpsrsN2FM8Rrs+RObm5AziVuZwAvL9Uu4hQ5JtHwVi16Bng1pnsYu
	vf7SRsNyd7um6pSjbhtXuxQMJkoYOpD8l9HPtx7iJ4A4PbTqmTgS5iWHBzOjchlSRI30O7jfkRR
	JW/CXKeanhcOAh0dTwE8zSFdCA97fJqaGtHmybPXJWDs6zkgjtgIcospMpsxC700vBBiayf6Tvo
	beX0jyYiIO7+g0MaQygA1S2fH2TT/kSmpplK4Ew+i+Gi0N98j4D1sMAMKMZKGDJm19EP7hVfDaF
	ZWGp3e6VERg3PYaHd14p6klFjTwq63wAGrolNSd2z0KAken85SSkLLmC9BqHtJ33XmBvjfNWTZL
	CdSC9fySTgNwnCZ+hqA8abxIJI8PGtTETJ48nvnZKH0AIWg5PwqfqlVvuXqO9uUPgr/wrtPcyA2
	wO82xcmVCyNPcqOU81RSbfCmOJA2jQuAAN0UhyOKWupRds79N+4U6hYyZBAP4D2fEWBENyB4SQS
	73O2/WS7Ics6tZnUQ8ysC/vEirZfPg==
X-Received: by 2002:a05:6830:44ab:b0:862:c9e8:576e with SMTP id 46e09a7af769-863f89dda0bmr10968796a34.21.1796665928087;
        Mon, 07 Dec 2026 09:52:08 -0800 (PST)
Received: from neuromancer ([75.28.21.198])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313e75sm11215911a34.18.2026.12.07.09.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:52:07 -0800 (PST)
From: Chris Morgan <macroalpha82@gmail.com>
To: linux-rockchip@lists.infradead.org
Cc: devicetree@vger.kernel.org,
	shawn.lin@rock-chips.com,
	linux-pm@vger.kernel.org,
	heiko@sntech.de,
	conor+dt@kernel.org,
	krzk+dt@kernel.org,
	robh@kernel.org,
	sre@kernel.org,
	t.schramm@manjaro.org,
	xsf@rock-chips.com,
	Chris Morgan <macromorgan@hotmail.com>
Subject: [PATCH V6 3/3] arm64: dts: rockchip: Add Battery Gauge to Anbernic Vita-Pro
Date: Mon,  7 Dec 2026 11:52:02 -0600
Message-ID: <20261207175202.3423121-4-macroalpha82@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207175202.3423121-1-macroalpha82@gmail.com>
References: <20261207175202.3423121-1-macroalpha82@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Chris Morgan <macromorgan@hotmail.com>

Add support for the Cellwise cw2217 battery gauge to the Anbernic
Vita-Pro.

Signed-off-by: Chris Morgan <macromorgan@hotmail.com>
---
 .../rockchip/rk3576-anbernic-rg-vita-pro.dts  | 20 ++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dts b/arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dts
index e66803b5399c..d4abd497f355 100644
--- a/arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dts
+++ b/arch/arm64/boot/dts/rockchip/rk3576-anbernic-rg-vita-pro.dts
@@ -954,7 +954,25 @@ hym8563: rtc@51 {
 		wakeup-source;
 	};
 
-	/* cellwise,cw221X battery manager at 0x64 */
+	cw2217: fuel-gauge@64 {
+		compatible = "cellwise,cw2217";
+		reg = <0x64>;
+		cellwise,battery-profile = /bits/ 8 <
+			0x5a 0x00 0x00 0x00 0x00 0x00 0x00 0x00
+			0xab 0xb5 0xae 0xc0 0xa9 0xa4 0xcf 0xaf
+			0x96 0xff 0xff 0xd7 0x9a 0x83 0x70 0x69
+			0x65 0x65 0x65 0xb8 0x81 0xd9 0xaf 0xd9
+			0xd2 0xce 0xcd 0xcb 0xca 0xc7 0xc8 0xc5
+			0xc2 0xba 0xa8 0x96 0x8a 0x85 0x7d 0x7a
+			0x7f 0x88 0x92 0x93 0x94 0xd3 0xff 0x5f
+			0x20 0x00 0xab 0x10 0x00 0x91 0x68 0x00
+			0x00 0x00 0x64 0x3c 0xa0 0x89 0x00 0x00
+			0x00 0x00 0x00 0x00 0x00 0x00 0x00 0xb2
+		>;
+		monitored-battery = <&battery>;
+		power-supplies = <&sgm41542>;
+		shunt-resistor-micro-ohms = <2000>;
+	};
 };
 
 &mipidcphy {
-- 
2.53.0

