Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663968;
	b=39QoPFyc+rrkJKZA3ZrRqnvdyLt60Zb4x1rnDHzxd0WhZO6LD5nzD4TGPpeg+JsjVvrE
	 Pee5ltY3gy94qlBaMU1tMSZBagRsdgNitATilqTCQps3cP+IKEZ9jp/WCclIBawaMeGjR
	 0d+Iz5Dba/vXdck5QSAvCcWip9OelNklJ+msgGtPIreJhFRz+h8rhPk1clCUNO4JfmBDT
	 1xXYoZUpHU7Aa1bMY0DgFwKXG8UVKW+yt/XVtYrEPDsiHX6F9GKpnCJcaNHdiR4sNAmCO
	 W6nCmfsd8Okw8+9V/6F6V1wu/kDI4s1KrjkLe7thZhv1wzqhpLCOjnRM8LJnXJM/7Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=E0N99zSb12bt/KwgWXdmgn1dLTbDmJTrnQ6toWwwhUg=;
	b=HrrdL7oJ6HdKMhskZ1jQoN7RSdSdKBPngvDl2i0bsRb6XrR4qzImEKU5T8pF3O9CmyVK
	 sDEWAD+gc44icPyv5oEvsSpf0BuuBNk7S/wBEOAHX0O8pWOuw4tiFczxi8JAP0Lks9i7d
	 fLDqSFht/A7nPEfhS5tE8/JpweV3grDJq9NHLop5stno3f6Zr/DwXlLfslPlrv5vR2+/8
	 mFTxiGCQQ8MClVtVjPb/73IqEs692lsNtI5FfDmKG5vYMPFbRm+2pECyTrKAeW2L4TDxv
	 m+OMpgNh6sGpMKCMDwm2ho6EeY9TOnI0++ld72lHsbsd8NkC+b5EXL7AYkRHqntchuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QkJFidzd;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 677B5606A31F
	for <linux-pm@vger.kernel.org>; Mon,  7 Dec 2026 17:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 677B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QkJFidzd
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0414c1062so21307615ad.2
        for <linux-pm@vger.kernel.org>; Mon, 07 Dec 2026 09:19:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663967; x=1797268767; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E0N99zSb12bt/KwgWXdmgn1dLTbDmJTrnQ6toWwwhUg=;
        b=QkJFidzdxhyUkuLthgdFqNZmSqSqlrPRHEgAZzv+2AyFl/j0ZWLbH1/3qD21r3bNC6
         u83Pp4tDzx04Ax7MPjngvlyqrYAoST7veAwzZzYtFo3U80kIbELPx1LvrQNDSR6QBByj
         9S4bOAF9V055aT59V9irdOoOEda1g4ttr9LZ0Vb7QozQMMkD90J7qn/zBF1NqzokJmJN
         xDg5DRTAwb4chqGX1PJsyYqayGgWBCo2+r364Fq2kkuxGrVgTL7r1UPNEmb0j9Y/nxQs
         mMJfGQ8OvXz+gMG2for1RZIpzS62ZSOYNCU4XPL83hmqQoz4yCZg4VUfrDI4mKEEfY7u
         CWBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663967; x=1797268767;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E0N99zSb12bt/KwgWXdmgn1dLTbDmJTrnQ6toWwwhUg=;
        b=ef4sLEWIRdeQPlQX6HRnIO0N/OO73tyAdlEWPOhxG1RwdXD0VBwg0IBI+Bu0/+rDSi
         iXG0fiAXitTZUnojz7jYRJLyZl/a90QgRjx25ALA3nkvR8xJsiO0bSXIzhB7ho5xZohc
         dzz4n6/xYy18MrIGhnM+NnAS+9d/GS3Pp6dQwcpeScMDlJkQxB3eEunWXzJxJTj+5tRW
         zxVoR9+yBhuzD/AiOluVsotFY4wCueRx5R1yNOaGYgnMQjzY5fbDbgUwzSsnKnoim2rQ
         XWYvLio+9mnt3TcA86hDNVCxKrBH+QMbkxVh1Gz7nQS/ioTlR9wwdxDnMqUjD5UjxYZ5
         nMJw==
X-Gm-Message-State: AB4q+uHCzP5mIGDeRBlAYUl2ON1PLVVLAyyV9zu17NxSQeIkcsJpIGlw
	JanpZN4b3Mbi8jV7flVufz9WqXeYv/Up9U1VUve93gGPjKPb/vKqMvryaNHIB8b+GzA=
X-Gm-Gg: AZFdTZcgg0DcoOFlKlSRn/8ABfdSh7uR9ItYNfMKtPjXPMVe2Ze5pzc4DW4vWW8GISL
	+OdLVr8m9lDGo+5Ed3daiGHkzl3GXUEbvVK9lYQHRUV4h7fDIV7oX58Vbx/VVfnQnnNM4752vXB
	fUA6xX5+6KiL7ZsF6eSPHRaQzse5jW0Bf+fz+wv9fJD8GbzYtvcDVjuTeJGObckk2vYJEdgsJGh
	Poj+btwSLl0EP6K3rbRLbkvifhP96sYQm2MCtV0TqJMJD8OBGBUeg5Ss3NXLs76/jNe/Q+Oswul
	OiANiwS8PxeUf9lToLsR6fyqCn3+Jy68frZ6PLdyECTNfdztYvAYqJMnRd1GDCFiGSwYElocenH
	Fy+n+s74j3V+aohSFUfbzhhcFtcfMjCzav6O/JRkF3SP+l3XUw3Hwwyz2khOjnBj3JHPt7oIp8P
	RcGGX5qoqmUa8J9/E6Jtk38cOvK74N2JS7IY86+0WMbtuE4E8llpafYefDuk/r51+NUiiBkWRdA
	Y5H89eZuahcd2cUxwNOKZwFAYbzxv+GyQSL/1dD2dKYBB0rkrqwtRWaH61fHTBem+GGXn6mjayb
	Abms70GlqMDMzG3Gtkp0IWH4clXwRuHGMFXPurghdieun6V2tYhbQKpJyIi9CRM+Nuefevc82uV
	VY67IfAh9NU497ysfuWxxvEsbBme387N3UUcK36bA/SY=
X-Received: by 2002:a17:903:22ce:b0:2f1:6fcf:fafe with SMTP id d9443c01a7336-2f1ba2588e0mr99727765ad.61.1796663966631;
        Mon, 07 Dec 2026 09:19:26 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f007sm54023145ad.42.2026.12.07.09.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:19:26 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-media@vger.kernel.org
Subject: [PATCH] media: ti: vip: Fix runtime PM usage counter leak in probe
Date: Tue,  8 Dec 2026 01:19:11 +0800
Message-Id: <20261207171911.59277-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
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

pm_runtime_get_sync() increments the usage counter even when it fails,
and the error path here does not drop it. Use pm_runtime_resume_and_get()
instead, which leaves the counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths. The patch was prepared with the help of an AI coding
assistant (Claude).

 drivers/media/platform/ti/vpe/vip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/ti/vpe/vip.c b/drivers/media/platform/ti/vpe/vip.c
index 9f71cf0ffa6a1..a5fa27ed8cb25 100644
--- a/drivers/media/platform/ti/vpe/vip.c
+++ b/drivers/media/platform/ti/vpe/vip.c
@@ -3587,7 +3587,7 @@ static int vip_probe(struct platform_device *pdev)
 
 	pm_runtime_enable(&pdev->dev);
 
-	ret = pm_runtime_get_sync(&pdev->dev);
+	ret = pm_runtime_resume_and_get(&pdev->dev);
 	if (ret < 0)
 		goto err_runtime_disable;
 
-- 
2.34.1

