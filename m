Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903832;
	b=hwyNKXYJKKG6gntAJcUdcYOw4sV+YRgaIdvBWy2GKbhRnfEUd7YbyQRT9r1CnZ5wrAJQ
	 b634vr8DHg8pBnLqeYS5S5WRuLnhFfEU8LS8zF7D5JWaYCnG6nbbZ4mZdUQACgheILzGb
	 JWLJ3d1Ralme1JJxf1avtjl3dAqu3txlKWSTl82iuwfglJJIHJTCZrj+VspHxt/TSemyg
	 TftoLvfNv7mlNreVw6XawUAHhAm6vyOPIqsrzke4WXNJ7SnY1cgON+CKe6y/oCnIHJGJx
	 J3ScfaQVmkUKBqrxkWXnFNnNMQE6QGyfIPQVpxxT5Va5esQa1W7VMPq1pvew/3m83Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903832;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=rrbd5nar2B7c4KipOwOlhjgIW7Oop8mvKF1rh5RJzGw=;
	b=VHyJKYGiGtziLkDOEI1T+1GoMFkUeCO1FbVq6cQ6UBaUHAhU9V2qemxkUT+7gU6dEclD
	 WUL2bW0nn1zkJWQKzowOLYTLuohH1TBZie5zVazaWArlndVXglPgGHnIi6qPfL1JNMM72
	 WvnDicKsXXzrwZLkKINfHAn14O9NdDMIFLHU4/+lf7PB/R1poXNHznjkuYAi1kzXC/P+j
	 +Ag7ftrBMcqzavXqx74890N7+ZyhgAzRAF8+i9Yib5OiJ4jXUg1qB71k9iS3EOIeWpg2G
	 vUVz1n7A1Dj5iDV72+/qvo1QhDNBihxcINzYgR5DGiIvP15tbcitqDRSlD8N1LJgIQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=qRJrF+yp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wUbe9X5v;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE8960A383A
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DE8960A383A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=qRJrF+yp;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=wUbe9X5v
Date: Thu, 10 Dec 2026 11:57:09 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903830;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rrbd5nar2B7c4KipOwOlhjgIW7Oop8mvKF1rh5RJzGw=;
	b=qRJrF+ypkfM0RBglPyVIS/lWpqieeSOUnP8fFHrZBVsxduwy5u+D1JYrUsxqSeFNIQl3um
	AgKDPb0s7gwwQIlI6jYkdBydndHFoEE3EP2qT+GmYY0pUfr6W3qVHF3tRvaTOGcZGoY7n/
	98Qr1V2SWsctnG2TuDrPaD57MWT84X6GGiDebPgU0/rtQycIq6NZgBFocg0RO2BL7ZO+0P
	iTM/InHpBjv88CUppXnj3wAwV2Qx4GGnDqXiCq3jnnwfDN3ijFNlAqsUeywxr6AvYMUfWn
	vlCCbL0zSTF1d6nHcQYWCk6Pq3cxkWA0yGae2G21SkLf4Zy3GMG4thwmycJ0AA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903830;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rrbd5nar2B7c4KipOwOlhjgIW7Oop8mvKF1rh5RJzGw=;
	b=wUbe9X5vEOBCrOpt2JshjwY/5f/F1UXzHUmATQWcumi4ZpPnQ5OZDGhfro4GmBMAYHMJfj
	8XmvnGLvI6tYQFAw==
From: "thermal-bot for Stanislav Aleksandrov" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject: [thermal: thermal/linux-next] dt-bindings: thermal: qcom-tsens:
 Document the Halliday Temperature Sensor
Cc: Stanislav Aleksandrov <lightofmysoul@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690382921.2286038.11053366400984781796.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     07e4cb69582e3c5831b931f87b97568a7c43998e
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//07e4cb69582e3c5831b931f87b97568a7c43998e
Author:        Stanislav Aleksandrov <lightofmysoul@gmail.com>
AuthorDate:    Mon, 30 Nov 2026 13:46:21=20
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 16:44:54 +01:00

dt-bindings: thermal: qcom-tsens: Document the Halliday Temperature Sensor

Document the Temperature Sensor (TSENS) on the Qualcomm Halliday SoC.

Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Link: https://patch.msgid.link/20261130-halliday-dts-v4-7-8bd36ef89b74@gmail.=
com
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Docu=
mentation/devicetree/bindings/thermal/qcom-tsens.yaml
index c78074f..3b440f3 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -57,6 +57,7 @@ properties:
           - enum:
               - qcom,eliza-tsens
               - qcom,glymur-tsens
+              - qcom,halliday-tsens
               - qcom,hawi-tsens
               - qcom,kaanapali-tsens
               - qcom,maili-tsens
