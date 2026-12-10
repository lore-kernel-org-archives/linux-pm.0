Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903857;
	b=uWnE6/EF4N1Tq5/JnXPzmxVk6fAD4MvLHTxhOfRWh43WF0hqLSAVEwHUjtHxsMTKUzeO
	 x8nYa4OqfOi20mInp45m/jWOV+MXXcN0wTqPNhDwN6IL3QD388ogJaMu6ikUexV7bZNcz
	 t5hGrxoZoGuU5BNPlkDBxS3uaT1TOlJSPmMYrb3xqaqNDZYv6moCcKSTWQMK8noLnHzlz
	 iebaGZh10sw2qZo4vMR7PqpGIYSQXH51URPt4tKCWN9jxssOXIEqzqhVBJuzYLLEgDZq/
	 v80pXgSuWvlawFhq4wrne8xPIFLLpl7fx21KlOkqEgXK1Dt7pwyxryGE7HFKyGVVC0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903857;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=jUYMxzWMuUnxC2CoDW5UdN1f6T4E8SHfOsxMOpshgww=;
	b=KRJ8LgLGv4U22Yjv2hV8JN+SsSLj+APL85C7ndqbXT2ygQhB99rRRUr6L/YZMV0rjfzV
	 LXlMExX2S85RFrh/rNPTCjzr352WeGj5vqDPq5kocqiiBpoTf3YB/FGX8axKaaIfo9kru
	 e0CLlaMIeOCRMg9KDl5VHyoaPlDBhOvq5fJRjYUo1c8ZhGOujjxVparilouqUg+YPtk/J
	 Ny9b78nlujeR1pad+PKUuiEv7B3WXavhwlCbHv4nyrUG6zpIIoMI4k1V7BRmT+b6LaEvr
	 cAoQL8OPs7jjAyusEU8hx7wZEnqZ1e9kyB0ZuNpuUJfH73OAl9y23GjAMnuBfXvc+FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BaGccfXC;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=IOYv7MgB;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B918D606A691
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B918D606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=BaGccfXC;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=IOYv7MgB
Date: Thu, 10 Dec 2026 11:57:33 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903855;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jUYMxzWMuUnxC2CoDW5UdN1f6T4E8SHfOsxMOpshgww=;
	b=BaGccfXCrKDSc0RFp4vRSx03KKl0edDPxsCRgHgPo3zscnTlqhNbLPWF6tlmznGAuDq4zT
	2/H1Ao9Ga3O6ghJP8nJcaN31tmw22tJg4KL6F1cNbVjdaJ4/akWHI0S3prKuoEvxTZpjDW
	RIOJFm5d+kfzef9k7Wf6YMuYPKS9fy/dY5cyp3pAH+zcdpHNGpy5O8pK9E003MHKB369yh
	61dHtlJivqR9UjDvba/rG+RHqd+sqcLO6CNriUtYX4po5lRRts8ARdObE3npVTFNZiDVoE
	Lqbr2ZQvYJ4JO5+ISrEd5KklTv42S9wvfN/2sTkDtm0i/rTXBmMetQIL/0LY3A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903855;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jUYMxzWMuUnxC2CoDW5UdN1f6T4E8SHfOsxMOpshgww=;
	b=IOYv7MgBCl2hl9L4ZwlbsokVAmSMeqzDA/tHYxkvbIBMdWYd80m7dSq3kQNjYJn/nnQ/GK
	jzKDSQq36OdoDdBQ==
From: "thermal-bot for Tudor Ambarus" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] thermal/drivers/samsung: acpm-tmu:
 Disable regmap locking for MMIO INTPEND reads
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>
In-Reply-To: <20261026-acpm-tmu-fixes-v1-13-0637431b7268@linaro.org>
References: <20261026-acpm-tmu-fixes-v1-13-0637431b7268@linaro.org>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690385361.2286038.12463264577678356549.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     2d80d27cc5b740f94c35c2247cf655ac0075b340
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//2d80d27cc5b740f94c35c2247cf655ac0075b340
Author:        Tudor Ambarus <tudor.ambarus@linaro.org>
AuthorDate:    Mon, 26 Oct 2026 16:01:30=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:18:05 +01:00

thermal/drivers/samsung: acpm-tmu: Disable regmap locking for MMIO INTPEND re=
ads

The regmap in acpm-tmu is only used for full-width 32-bit relaxed MMIO
reads of the INTPEND registers, with no read-modify-write operations or
regmap cache. Set .disable_locking =3D true in gs101_regmap_config to
avoid unnecessary regmap lock overhead on every INTPEND register read.

Signed-off-by: Tudor Ambarus <tudor.ambarus@linaro.org>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Link: https://patch.msgid.link/20261026-acpm-tmu-fixes-v1-13-0637431b7268@lin=
aro.org
---
 drivers/thermal/samsung/acpm-tmu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acp=
m-tmu.c
index 55dc01d..0a3a5b3 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -127,6 +127,7 @@ static const struct regmap_config gs101_regmap_config =3D=
 {
 	.reg_stride =3D 4,
 	.val_bits =3D 32,
 	.use_relaxed_mmio =3D true,
+	.disable_locking =3D true,
 	.max_register =3D GS101_REG_INTPEND(15),
 };
=20
