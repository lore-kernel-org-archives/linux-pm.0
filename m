Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796903844;
	b=i8Kuf6RPXcJ7ijDNEj3BYVxIpmyFiqaqg556TD1JsPzj03fOJSxHg7EnDABc2exccgGp
	 7NSAsOr0Jiwt3uiPi6fF6U1DHfDZKIhPV6u1RszFk7ChemU1U8dJvlw2hlc9jZ7YQgbWc
	 C6IVs2zMsxsVYHQnnlZQrsCh8yLmo4W1Tr+rEryXQKwc5gzcwLlzGIPHmOPDCktuAo88f
	 ToMBR8KEUUod2KQKEbPwOCPiyzsC/YIFHoZ6+tf5Rg+O2ov/QXZRNO9roZbjXUt0wADCo
	 xET6WZ2Vh34cyHqq026NnHvlLMiOukXOTyv+Fu09V2xdA+PI5Mkq/MZP7JMNabMo/ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796903844;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=HvlQUjqoi/l0FALGPUUWbU/haSlDQ6kkqxXFTn/khLE=;
	b=bWrX+VR6FTjD/tOo4JNiaJw5cLwi4TshLQAXBCU5mowMNvGQVOkNDiNpx4u/SuMxaBH8
	 kGHUWkuDaB8n0z4GlReK7Tl2F424coEk3ioZIHGl4+pXkN/+TnWGOyzM/Q+Gel/Pafagj
	 SfXV3vh6YBxep7gFrchukl0tcljIbdbPksa0yC4LgxgEdcPDGixa/I1Fpyw/7B0jqD0MA
	 pZTWnyV4D+JHeKKKigu5+QIlAk/EZP8JfSlI4KiE2pWAqvjqdHGLguEJ1HrkHYkE3MwDD
	 5fbh+EXNymSp8wrNsfMOddzE5gyaHdwHacTmtKe+MvONLbbkxNGuzmhPQgza3z6UxQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=OeIeEOt5;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="bPz/3Ule";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F426606A33B
	for <linux-pm@vger.kernel.org>; Thu, 10 Dec 2026 11:57:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F426606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=OeIeEOt5;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=bPz/3Ule
Date: Thu, 10 Dec 2026 11:57:21 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796903842;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HvlQUjqoi/l0FALGPUUWbU/haSlDQ6kkqxXFTn/khLE=;
	b=OeIeEOt5Qo2mjpQKKDwlEem3wiSQr9NlDOjY1beVLugdqzbhXyVFQceZJ1RSnE0GcOkeDn
	92Siqp0Y0Z2mqBd4FKXW/uCm2CoS7IgX2mo3l8lMQi4cQUJsXOCKcJG8BtIscsnz5FUsCB
	2DOdf9T+5KBdewFE7wI9tKmukIdGWLjDxah4dnzuLkZh+q5ViyGcHNdRsXo/K6sN/T/1P9
	u5YWFWTYZ/gBfcJsug2RkQs7JjpZV44PsNcSwJEJkXpCC6P3dXJ3sHGxuxaNxBfLn4kTYs
	9rQgcxAitPE85jvYbfp80wqKg0PJM0jSx0TNh9Qr4qMK2z4dB/f0Ko2f1a6Teg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796903842;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HvlQUjqoi/l0FALGPUUWbU/haSlDQ6kkqxXFTn/khLE=;
	b=bPz/3UleqKhYEmWbDeCBUqUEuncKuEQb07W6AEGWO6FLF1Hg+tzypX3Miqv9DYZAYh77A8
	wOB8L4z/ztOxrWBg==
From: "thermal-bot for Cunhao Lu" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-pm@vger.kernel.org
To: linux-pm@vger.kernel.org
Subject:
 [thermal: thermal/linux-next] dt-bindings: thermal: rockchip: Add RK3572
Cc: Cunhao Lu <1579567540@qq.com>, Daniel Lezcano <daniel.lezcano@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, "Rob Herring (Arm)" <robh@kernel.org>
In-Reply-To: <20261203-add-board-ok3572-c-thermal-v2-1-2f1032e09890@qq.com>
References: <20261203-add-board-ok3572-c-thermal-v2-1-2f1032e09890@qq.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179690384124.2286038.12064604706382578582.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the thermal/linux-next branch of th=
ermal:

Commit-ID:     5900e24d691767523ecf480f118dc2cd8ecb34c6
Gitweb:        https://git.kernel.org/pub/scm/linux/kernel/git/thermal/linux.=
git//5900e24d691767523ecf480f118dc2cd8ecb34c6
Author:        Cunhao Lu <1579567540@qq.com>
AuthorDate:    Thu, 03 Dec 2026 15:10:26 +08:00
Committer:     Daniel Lezcano <daniel.lezcano@kernel.org>
CommitterDate: Wed, 09 Dec 2026 15:19:02 +01:00

dt-bindings: thermal: rockchip: Add RK3572

Document the rockchip,rk3572-tsadc compatible and include RK3572 among
the TSADC variants that allow per-sensor child nodes.

Signed-off-by: Cunhao Lu <1579567540@qq.com>
Signed-off-by: Daniel Lezcano <daniel.lezcano@kernel.org>
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Link: https://patch.msgid.link/20261203-add-board-ok3572-c-thermal-v2-1-2f103=
2e09890@qq.com
---
 Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml =
b/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml
index f623f1f..f9c009e 100644
--- a/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml
+++ b/Documentation/devicetree/bindings/thermal/rockchip-thermal.yaml
@@ -22,6 +22,7 @@ properties:
       - rockchip,rk3368-tsadc
       - rockchip,rk3399-tsadc
       - rockchip,rk3568-tsadc
+      - rockchip,rk3572-tsadc
       - rockchip,rk3576-tsadc
       - rockchip,rk3588-tsadc
       - rockchip,rv1108-tsadc
@@ -152,6 +153,7 @@ allOf:
             contains:
               enum:
                 - rockchip,rk3568-tsadc
+                - rockchip,rk3572-tsadc
                 - rockchip,rk3576-tsadc
     then:
       patternProperties:
