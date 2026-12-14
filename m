Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797232981;
	b=BMyXUdxSDJ1sF08xsm+/AI+rHhKODomNmlJpkpG5dWiU24wc/pgkxvYuqC9IA9YoLXcg
	 bkF7hDigHsZUYl9Gpl4nHW16xufvOMxugkvRRtSN6+5uH3j833VqhUs0NZoMlFAX6DCjP
	 TJJ+nLuGZm5wxLeDhWLqMuKO6jD6/9qml3tHv6Il00DJLd0AtYjuRhnwOTxgYzOqhGPZU
	 Naj0QLpFKhXne04kOtwJj27Yp57IUikddHaNIa/Mz33oRSSmj7yHMW90Ph/Hqyps3PqIj
	 xcs+a03ZT3N2WoLF1pqN57fUOYXFoINphb6hbGp0nfL7UZeP6TjLhvIk/jk6rv4JB2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232981;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=oyZmSutDmpVuDMC8qDMTydQUQewBoaLSQydbQaWPWHg=;
	b=kqUKQDMxkMx+InpOD0AZ0SumCeaS9uJILsz/ntLfQM5mOHYYcW6TzWPE1H7ghdQGXfrM
	 EVc6x7XEWIxwrDSj8oBRngfL6rgxQ8T3UBh2pzkvTxmBElCaLRVfK3GbDnJsQNtzu8hBo
	 Dl15aBIvOKINqK6hdnSeFfwoteK90/lp+pChJXYn2PriQtmO0DvK6T0Any9CW0NdryAdJ
	 6087eJh9xOP72lqxV8hPaI1lNVHpqOwW66aMXJPhoDisFJOKqBd51GsCvzFx0/3waKEJi
	 LsFr34vp9rkvPjGZ7aTS3bQbPz0QVXzfkUu5SQbMSOYYJi9PE5LG+fcaMIvf9CIE2gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=ZRTVM7nB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21FF606A329;
	Mon, 14 Dec 2026 07:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F21FF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=ZRTVM7nB
ARC-Seal: i=1; a=rsa-sha256; t=1797232969; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=JxNpfQH9T7aFwXFanilHIfgcKV84yBodjxPyidOXuqtM5hQ+feqyws9mCKS6jjnZcl4Xb6HVP/WZaGs7uoTe0agQHgT6sS2OcP9tM8Ct5ubtysjppvRcyPWWe74AiUg+KaGxXFKEYL4wrTQOb2yqvT6F0MB+MDgQmZ+n1Cs0BxI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797232969; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=oyZmSutDmpVuDMC8qDMTydQUQewBoaLSQydbQaWPWHg=; 
	b=XjHap0tJgzLGrbblyc1xQnkffjN2Cu5pQbVDAbTkP02HcXHWnolqYXLlmGpFu2MAaYycy8zEMg5kZRUGYmYk1/8THLrLFqjirn+Yx/VCAxoLSm/0k43qDvY834C3qc41omjR+0inu/FBoWr5bDrJhs8J6gCsccGtZqaR4SbHhS0=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=ZRTVM7nBz3z24kB9eiabSAtyZNnRTYuzfr668g1OgVXfGdy02HcABTRgxLSMpHrWxoOnQVMXR4+HUSjSfjG+SrHcDMnoi3D8vBgnNU3z+qnYh99x7aNpmkVWLRLMYR6W/Gp/KgwNbooQAcGaUsYQkYtUQDvdzbJIofJF8KXaisk=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=oyZmSutDmpVuDMC8qDMTydQUQewBoaLSQydbQaWPWHg=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797232968050818.3882084170547;
	Mon, 14 Dec 2026 12:52:48 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 07:22:26 +0000
Subject: [PATCH 2/2] pmdomain: qcom: rpmhpd: Add Camano power domains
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
Message-Id: <20261214-camano-rpmhpd-v1-2-1bb34ea7914a@inferno0230.in>
References: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
In-Reply-To: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-pm@vger.kernel.org, Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Add the power domains exposed by RPMH in the Qualcomm Camano platform.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 drivers/pmdomain/qcom/rpmhpd.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/drivers/pmdomain/qcom/rpmhpd.c b/drivers/pmdomain/qcom/rpmhpd.c
index 3f50e7d5dd10..1d02a75916e1 100644
--- a/drivers/pmdomain/qcom/rpmhpd.c
+++ b/drivers/pmdomain/qcom/rpmhpd.c
@@ -238,6 +238,26 @@ static struct rpmhpd gmxc = {
 	.res_name = "gmxc.lvl",
 };
 
+/* Camano RPMH powerdomains */
+static struct rpmhpd *camano_rpmhpds[] = {
+	[RPMHPD_CX] = &cx,
+	[RPMHPD_CX_AO] = &cx_ao,
+	[RPMHPD_EBI] = &ebi,
+	[RPMHPD_GFX] = &gfx,
+	[RPMHPD_LCX] = &lcx,
+	[RPMHPD_LMX] = &lmx,
+	[RPMHPD_MSS] = &mss,
+	[RPMHPD_MX] = &mx,
+	[RPMHPD_MX_AO] = &mx_ao,
+	[RPMHPD_MXC] = &mxc,
+	[RPMHPD_MXC_AO] = &mxc_ao,
+};
+
+static const struct rpmhpd_desc camano_desc = {
+	.rpmhpds = camano_rpmhpds,
+	.num_pds = ARRAY_SIZE(camano_rpmhpds),
+};
+
 /* Eliza RPMH powerdomains */
 static struct rpmhpd *eliza_rpmhpds[] = {
 	[RPMHPD_CX] = &cx,
@@ -920,6 +940,7 @@ static const struct rpmhpd_desc qcs615_desc = {
 };
 
 static const struct of_device_id rpmhpd_match_table[] = {
+	{ .compatible = "qcom,camano-rpmhpd", .data = &camano_desc },
 	{ .compatible = "qcom,eliza-rpmhpd", .data = &eliza_desc },
 	{ .compatible = "qcom,glymur-rpmhpd", .data = &glymur_desc },
 	{ .compatible = "qcom,hawi-rpmhpd", .data = &hawi_desc },

-- 
2.56.1

