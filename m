Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859658;
	b=LMnkjzD/j9BZuxU76asup7CaPfb2VLdL/78NxnyUGt/0FGj6YyQmEB8iYE2n+YDbOlvW
	 3pemOtZPlE93gEAhPB800SrcSenA8lNimeTW0zC/yJ29XglR9yVSPy3elq0objzErQLXB
	 z9BMzQ7Mppy+h28NrpUdYAHon2NXKlGGEU6WjnMZwDOGhdW36C10rr1LkpNhJKd7OLAN/
	 rj0kl1pz0OvkBpMEGGZ+916AJspYIfcQrh7xIUDLN6CX2PUcQFpg2L2ZN3goW+Tdht9dr
	 FzB6ZBigz37jZMkGHKEXvvV9qPpvb5Shos8r9uINsijT4OHbJxRouwMKq2oEpsemAUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859658;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QqlY1DWUDSsYv9m7LJQvjTkicAbUpEsJv99VMOenD0s=;
	b=RBX713Kcmp1fTzsvSuA5M8MSuqlpO+1YYvthnDdq6VNa8y9cQHQTX+mPfa3EZqq0ftgu
	 FHxXbKEp9XwQlgSBEXzk4sGrIXAEMc5++HJ8YxpkgeuvjPmZ9+LFVTKgt9Mptuw63yrPX
	 7LeWK/93fKm9lb7OLmq62gTDlPQDot0rRtPHDFwyXmc9E9RaKWCrI8ZjZRjFXFryz+Ihy
	 MMXKEj5powwsJcdnjwAh34zOKtIKMN8jcMgHTAHFd4ZV+OrkBy4zRymxWDqRnFmpyL2ga
	 GYn7E3WnOR+b4AgVNER+VKu/0BSlUEQo5qn7JIsN8lyGRw34vUba2DqTRZs+EP8H5vg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BP+ROEKx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C866B60A380F;
	Mon, 21 Dec 2026 13:27:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BP+ROEKx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859658;
	b=tOpYu8P85NHp1cWSl/kAEraCtDdUZAnvHfrTNxHbROhmrvxuKcBVaVUkSCBvAk0+5V3x
	 BNqwd/F9hFiny7ccIc2X5mgp35aXoVvq30b7zwc+lAaZmrdoJoACLjVuNbHuNvrDXUicw
	 QokA2VZ5lZzrf8SVFcCjv0ZSXOB/9x+hND5El8a/0nHizujbTy0MWqGvHG1/Bb7kmp3Km
	 Ocv/Ab2bYI2crCCNvUngAxwfwewI1d8z55yMQKJx8QE5W7rD/2SfKlqgalVhw/I3ztNeW
	 XQhnVpNARpx3dfxdR+b0sZOyv/mA4jhOqPxXgUX4euR7rbeFe43ntojNZFPyX15a1oA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859658;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QqlY1DWUDSsYv9m7LJQvjTkicAbUpEsJv99VMOenD0s=;
	b=Yps7+Yr4tfisEigGsQsXx/xU6EzTLzvqtbb6pSbtAzWNtsNKpc5J1YNNqub2K617llPk
	 CCM1bemkm6Zm51ZL8Fg3DIsSYCiF4XQY8DV7z0dulZ6bc1ti+aWLnsCexMnRdsjn1dGgD
	 Ao/f1B21s4pWgsICRb/UlpMA/k4vG8NrlLQFdC8AkPH4nwchxYe+WX5iLOhep4mv64/fT
	 h/Kl4sMlYkjCAyTLWbee3eM/Eb6EhAqqWmGEuvVSk7L3y0zcYqmk2CZlRKCGruVdv1bpU
	 6q0SzRaoOmh/dxbLn1w3+kKzPehSyRSEDNRh28yZLL6PTYOx+S4PmlM5+53q9m7UAqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2B4911F01555;
	Mon, 21 Dec 2026 13:27:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859658;
	bh=QqlY1DWUDSsYv9m7LJQvjTkicAbUpEsJv99VMOenD0s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BP+ROEKxkFr4BHIirYOoMEsT0Dz+eH1c8GJM1kXJ1DqqhMopjN8gL65ywZaJwSyXI
	 xCDOa827lzLumdEuSJ7vo5kG7RmuAesn9XfXMlMK0axWwTbdO20EkVP4bF1s8TWRiO
	 2u2GPUdB0GdDYdRdMcm0nhnGikYBQ2DOyQ+nmdomPJ3cu4cGw/SdcZ6qBrATjJ7C3I
	 wNEsLBD/UkdiOaixOY8jtciDBRW/5xmiyq2zryB0T7nUk+JQ4gfmDDo+8Q41ogbo19
	 TvZzhkeSWbU2QfQ6n0dmAFhW9eQvQ559DwNLqfkQ+/fXeEWKrp06z+HBkLJYhebTxL
	 XIakag29fDOCQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE9605629D;
	Mon, 21 Dec 2026 13:27:37 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 13:27:37 +0000
Subject: [PATCH v3 1/2] mfd: max77843: Register the charger by platform
 name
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
Message-Id: <20261221-power-supply-max77843-charger-v3-1-eb4a87daa112@gmail.com>
References: <20261221-power-supply-max77843-charger-v3-0-eb4a87daa112@gmail.com>
In-Reply-To: <20261221-power-supply-max77843-charger-v3-0-eb4a87daa112@gmail.com>
To: cw00.choi@samsung.com, krzk@kernel.org, lee@kernel.org, sre@kernel.org
Cc: mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859656; l=916;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=cyhlR9LqfqWtm++0hZLdHiO4//ICKx6qpLP8DglQ2Xk=;
 b=BtMvAxv9SujSrsVeRlc1PGd1TYQVpyFXhPk9W2tXx1br9GdI3tFP3L5NIGgWBQrhxhZEmRBMq
 tQogaLc5RHqAq7tTJJzKElAZQdwPYMzLOVF6PMshGOIZlBYVO/0K/En
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

The charger uses the regmap created by the PMIC and has no separate
firmware resources. The binding does not define a charger child.
Remove the compatible lookup so the MFD core can create the existing
platform device without looking for a missing node. Keep the cell name
for platform matching and module autoloading.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/mfd/max77843.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/mfd/max77843.c b/drivers/mfd/max77843.c
index d38f1da..5b5bb61 100644
--- a/drivers/mfd/max77843.c
+++ b/drivers/mfd/max77843.c
@@ -24,7 +24,6 @@ static const struct mfd_cell max77843_devs[] = {
 		.of_compatible = "maxim,max77843-regulator",
 	}, {
 		.name = "max77843-charger",
-		.of_compatible = "maxim,max77843-charger"
 	}, {
 		.name = "max77843-fuelgauge",
 		.of_compatible = "maxim,max77843-fuelgauge",

-- 
2.56.1


