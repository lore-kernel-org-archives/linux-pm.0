Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046428;
	b=AGOnHhTUkRBaBLb0rYIK50iHFGkOs6cNNN3Q5bx7MJGwLG6tmUo3vLGKZfLyCL56lssP
	 qp5tm9PpjUIWA5r3VdTUnx3DZKi3Om4mrPsNhKgE7Lu09aNu8msG8Ebw5PKyIzB6R1B3D
	 Y0I/F1uVNj/01sI7qUKdh/GnUUPLYrhHLnh8MidPl1ljQtNQvGUrj1qKHM8UnWPTWYPSK
	 a6X21S7CjAiMB+6KvLbBYRonJGDDjvchTyRvA3mUO7rRlbldvMHZaD1RNMluBNfrK6lXV
	 k9HnJX+tQ4w5f8ciCnVU0OHq2+0kWvTsr99HNuUZsoMLN14x/LCOZImexNaM2QJjBSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=wBTPxC0PGPJb0ZzccTEatk6i4y8mxi4a8uE3Zjl+2mI=;
	b=Y1k499yBhefUk6hA3TDl2eznBHHkW2J7nXGs6qty5Wv0+tSIPDlFrWjW5Bf0ud73U7/a
	 3nkNSflYQNMR+1nNq+qTfaXjp1oO2MDEWKducsnsi2CjdGiFrgrIKDZf7Ouv4mrQrlQPX
	 1eZEficgxsgLZqMHZPxcC6Qp4r8kqmJ4++UpFy8uRkBowwHpygrYgKc5AQsfX58FVp3qd
	 CErt545BmaF5EkE0JKJq5O5xI0bKeNxvadfT4vYXIgM4IDJa5st6Ifsg4jcKg0w3CyW4J
	 2QqKPvExNMZXzh72fduE+GgJLwgMqdt+N9OMe1errhGerLnWAGVqsigsFrju2hA049Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZxu1jhQ;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC8E606A33E
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 13:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DC8E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZxu1jhQ
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c51c294cef6so416764266b.3
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 05:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046427; x=1796651227; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wBTPxC0PGPJb0ZzccTEatk6i4y8mxi4a8uE3Zjl+2mI=;
        b=oZxu1jhQRjijKXbBrofObnKydb8cKo33xhZe5C2e8vtPOAP6/Kjwtwk/Btfz3BGJBI
         BtXG5tPISpJCvntQU7rRceEFhR8U4leLJMxUByIMTQ+pfXmY2Zb949PGdLMhFuF26H3+
         hUcDTHLhgKjhuNiqxqJo8z9evwu/FFvsdKVYd5Mn107XPZSZpACIlcrQwxp8trVg4Ei+
         SKzxJJ3aiv1t0cju35piJ/m8FmaCd8jzGSSBmKIhEbGVWaOB/8sI1vuZCfRaOs/zqO4A
         D2R8Al3A721DCnzRbZpTRmRspxM1cTu8oNd0zupiqDTKgcmWRajlpXLC6cklPgjqRhxY
         hjDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046427; x=1796651227;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wBTPxC0PGPJb0ZzccTEatk6i4y8mxi4a8uE3Zjl+2mI=;
        b=S2gh2qJQrCK61A5A2NEIHeHy6vthmKfjhrC9FlEbvGhC+tLZECyVDmk/ofjcBSbCQu
         tyOZrH9eUrK/Z5BsOVH7l1uVyKsYUvabxyL1TyV13b+js+1PbFoJJui1MdbbapnpWgZD
         Aj6dD/eyCzvpp6r6NS6DgRnqFLc2CgiIFcGl2wxw90TYAnwFKDm/ts9rmT4NLc74Enbr
         Eild9VmwEyXBhFJ9VsMd7tL1xoLFJChoByqtLu9V9nO//FiEYp/ZV3wcr1+9/N0v2yvz
         Gb0SpfOKVnG1eacC2opLq8/O0Io8smYAcwzippwTttYpuPOMZDuVog8GbhcRRJTBLNO6
         sSNA==
X-Forwarded-Encrypted: i=1; AL+hErH6bMqtsjkU7KcPxicPr2/+Yz3rF2PDLPZeEe09Cmq1LUV/X+jVuabphAtbwGegoVBi1aGKZ9fwIQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ozFoT2GcZIqYF9ue0Z/Sg4B+4ArcUx1HeXZWOSm0TTQMec/TO
	IZ+Qr4IkobLYzElPohOBdzheKUYBihdhztEMba1J634ynytdaz3pu9nB
X-Gm-Gg: AZFdTZeu1l8v6kln5q0mUIocpiTWsXMWsjQl/bzqjEUEL00Xs2oDVlT/j9TxkcPxZam
	zX03fHRSUDGe8MtE0UpQsTTGf6wgdDkbwOTrShHa/mdZH7cNLRkEIXahiUWGXrnM2PY3sqmknxV
	Sy4HEJhpkH/vabdQeotuw5oS6t9XS/frl4sGbvN6ZM7skDmn9UIKzHCvfKK7UcP5HnNPr8vy7lZ
	jezTbI6OOacHUYZ+e6zsvfAxSzx4Um94/1nZGOYKgtksNiurXU7DWXWNUAH8ojkRfmcENKkVesj
	9kR7zw6j4DMFKdqEGxIN5uWW0bbuj55E/xVVeAeBfDi9I8BiSG8OsjCmcovTNhXZGFfXVm/lkXI
	9BulOQmYsT5c8lZe5qm3bNSXnvIKMyn3PTi50ynh1dz/tfSazqDWgZM6VU8RMK5IvAGcTWcChLu
	SVXM3V3+OGwe0J8Eaanj8tKPEaq01rPsS1REaerX2RibkHAzzCvfzI2W/7JSNZI0DqNAE5AwtO/
	7CDXXtvFtQSrmDeAyc12dhvQuUFEZRpwcJu/xdbQu0iya9pZAs58SdAAjg0ZUtRj0vk3v1epdKi
	CRs6yNXpJ3jRJOS1qP5CDyfy9og6pdbm/6nl2g==
X-Received: by 2002:a17:907:3cc5:b0:c2e:40a0:7978 with SMTP id a640c23a62f3a-c513aace8bbmr2473542266b.9.1796046426560;
        Mon, 30 Nov 2026 05:47:06 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.47.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:47:06 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:24 +0000
Subject: [PATCH v4 10/12] soc: qcom: socinfo: Add SXR2250P SoC ID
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
Message-Id: <20261130-halliday-dts-v4-10-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1280;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=a5vn5DpVaT8mu1GOsOoTkuEehrYDYhqnWR4mvsXIO3U=;
 b=VU4PP8Xo7jvwC8NpcZuPR+Qbd352zlVm7J6d/6Wh6oVD11p6hMC27TlcC9zyFZFEFwhb/S3fJ
 ortYvx87E91CnpXGI4+dlQvDxgTzKbRt1MS0xBNrY+ixKuy6dFScRic
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=

Add the SoC ID for the Qualcomm SXR2250P (Snapdragon XR2+ Gen 2).

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 drivers/soc/qcom/socinfo.c       | 1 +
 include/linux/soc/qcom/socinfo.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 18105ddcf04d..72d282f17b0e 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -529,6 +529,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(SM7635) },
 	{ qcom_board_id(SM6650) },
 	{ qcom_board_id(SM6650P) },
+	{ qcom_board_id(SXR2250P) },
 	{ qcom_board_id(IPQ5321) },
 	{ qcom_board_id(IPQ5424) },
 	{ qcom_board_id(QCM6690) },
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 317dcc26c504..3a3d7c7089d0 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -170,6 +170,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_SM7635			636
 #define QCOM_ID_SM6650			640
 #define QCOM_ID_SM6650P			641
+#define QCOM_ID_SXR2250P		649
 #define QCOM_ID_IPQ5321			650
 #define QCOM_ID_IPQ5424			651
 #define QCOM_ID_QCM6690			657

-- 
2.55.0

