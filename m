Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903883;
	b=2u0SirAAGQW+cQGJMkyulXPjFQMSPtYb7Rg8Mou2XBokg8iHFMRLAWVPzaOMY1nZJaGJ
	 FMwci2i0EI/UEcu9h9756VCOhsZ0qC6I/oIINGItFygpHDXLGIqmrg8BjYpDr77WoObRu
	 qARb+fSgQnJTkMs6B8dQodnOGhalPKT4r0gpXY1Ecac3ttIMMug6wx2Qv9UqE32yH5BYx
	 bxlsEc6NC7jwY2WKuSms++WhWNFUo4NK6RQr6Ay+lnt7STWndKfoKQB34TNMakWuyyeeN
	 0KJErKkWXnudqg4NCcn3CRdlWV4SuEjsLlDfWP4GvW2B4RFLJs1b/gcYAc3o/X+pojA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903883;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=YDlarG5MLR1yBL/grL46SOmK/RskGkBnx0nj2BZW+Fs=;
	b=Jgkka5xXT+LnBy35ApbKEQdPi7awAK/P6LU2yJG9S36U2MhJdV8TTk0EM5KvypkX85GH
	 B44XuhpSw6AnEj7lceenxLdeLv8m6zyr3QaFptEjIGx3l8WiaKizB9CT4lSxjlf7J7dev
	 fBglfn/XrseYc6Z+hKWBVcvBl3ojfvizwIWfGtD/x9p0S0ztgob0hK8giW4Q9/yZaYnp3
	 X4JRMqTwvetFL1od3akr/vzrop5A0tx7ruXBsJeOhLecq7dzZZeG0LGbTAg35pJDnYtZY
	 DqjRCja4+Mfk6LUnuQyt45GWzahVYQ9KCRm/+lJ0NjF945YTeHroy55YjckNsUeT5Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=aJevLcXT;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=75UjFwG7;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F32606A33C
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F32606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=aJevLcXT;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=75UjFwG7
Date: Thu, 10 Dec 2026 11:57:57 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903878;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YDlarG5MLR1yBL/grL46SOmK/RskGkBnx0nj2BZW+Fs=;
	b=aJevLcXT60KLHZcpuBO2/ayEvLb2NzqAlPCNS0oU48Ec/KQIHuX7Ch73JZjK9Fwj6ikCOs
	jLsbkxKN24fbbUdb/d5glwo80i+2ETeYV5kLoD4gVWf/X8GftVM/dhp9d+eBU+97MkdO6T
	/Ug3F6H6jcswwvTZywnsxt8ZerYYnSgx0/C4Yr8NbY3k4vw/iOFvwWwB4AKCIi7guaBIHI
	vGY2LhVHBBkJe0ly8umBTpFYCetNty4wofNUezTE/K53vImkeV6Ga3HhaxsoTRD8U8g2oo
	FF8glA4hfMwEo4/CQzbvGSJ42oy3c9rvXmtMDIIZwWtPjVZci93U6LoJjjmhGg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903878;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=YDlarG5MLR1yBL/grL46SOmK/RskGkBnx0nj2BZW+Fs=;
	b=75UjFwG7u+1wTPqqZ79kCxO5iiZls8FeKYGPcgLtCo76lhn27c3qKhxZKdWqLDi9kaK4wP
	w7OwFxjC0KTuO2Bw==
From: "thermal-bot for Daniel Lezcano" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/qcom/tsens: Release
 parent resources on probe failure
Cc: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Rajendra Nayak <rajendra.nayak@oss.qualcomm.com>
In-Reply-To: <20261021085749.3786101-1-daniel.lezcano@oss.qualcomm.com>
References: <20261021085749.3786101-1-daniel.lezcano@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690387715.2286038.389208224304015667.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     4e48fef758bef044dce5681e9b0a47c6135dc281
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//4e48fef758bef044dce5681e9b0a47c6135dc281
Author:        Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
AuthorDate:    Wed, 21 Oct 2026 10:57:46 +02:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:18:05 +01:00

thermal/drivers/qcom/tsens: Release parent resources on probe failure

On legacy MSM8960/APQ8064 device trees without a separate TSENS child
node, the Global Clock Controller (GCC) driver creates a qcom-tsens
platform device without an OF node. TSENS consequently uses the parent
device for firmware lookups and managed resource allocations.

If probing fails, including calibration returning -EPROBE_DEFER, the
driver core releases only the child device's managed resources.
Allocations attached to the parent remain, accumulating across repeated
probe attempts.

Wrap the parent-bound allocations in a devres group and register a
cleanup action on the TSENS child. This releases the resources on probe
failure and unbind while preserving legacy firmware lookups. Keep the
group handling in a probe wrapper so the existing initialization path
remains self-contained.

Fixes: 9066073c6c27 ("thermal: qcom: tsens: Add a skeletal TSENS drivers")
Closes: https://sashiko.dev/#/bug/linux-7dc6dad0-c471-47ca-b493-8402752cf13a
Signed-off-by: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: Rajendra Nayak <rajendra.nayak@oss.qualcomm.com>
Link: https://patch.msgid.link/20261021085749.3786101-1-daniel.lezcano@oss.qu=
alcomm.com
---
 drivers/thermal/qcom/tsens.c | 37 ++++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/qcom/tsens.c b/drivers/thermal/qcom/tsens.c
index ff7c573..5255bb5 100644
--- a/drivers/thermal/qcom/tsens.c
+++ b/drivers/thermal/qcom/tsens.c
@@ -1377,7 +1377,7 @@ static int tsens_register(struct tsens_priv *priv)
 	return ret;
 }
=20
-static int tsens_probe(struct platform_device *pdev)
+static int tsens_probe_common(struct platform_device *pdev)
 {
 	int ret, i;
 	struct device *dev;
@@ -1453,6 +1453,41 @@ static int tsens_probe(struct platform_device *pdev)
 	return ret;
 }
=20
+static void tsens_release_resources(void *data)
+{
+	struct device *dev =3D data;
+
+	devres_release_group(dev->parent, dev);
+}
+
+static int tsens_probe(struct platform_device *pdev)
+{
+	struct device *dev =3D &pdev->dev;
+	int ret;
+
+	/*
+	 * DT-backed devices own their managed resources directly. Legacy devices
+	 * created by the Global Clock Controller (GCC) driver have no OF node and
+	 * use the parent's firmware data and managed resources instead. Group
+	 * those resources so the child releases them on probe failure or unbind.
+	 */
+	if (dev->of_node)
+		return tsens_probe_common(pdev);
+
+	/* Tie resources allocated on the parent to the TSENS lifetime. */
+	if (!devres_open_group(dev->parent, dev, GFP_KERNEL))
+		return -ENOMEM;
+
+	ret =3D devm_add_action_or_reset(dev, tsens_release_resources, dev);
+	if (ret)
+		return ret;
+
+	ret =3D tsens_probe_common(pdev);
+	devres_close_group(dev->parent, dev);
+
+	return ret;
+}
+
 static void tsens_remove(struct platform_device *pdev)
 {
 	struct tsens_priv *priv =3D platform_get_drvdata(pdev);
