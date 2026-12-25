Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798226940;
	b=O6CrjUCxi/BTlBbH5Ni4BAD5iLbk9peSDRz1pIpZRhbgrxTE+B7o6VfNLmlSrH1eAmLa
	 eKuA0QjZvvjqu7wxR+3yikqxmggO0VQMS6LXT9znx/ciX6mWy7HCJi/OIH6mTXu9TPMXP
	 ynrmT28dBDKpBjknl+Cd+/uhLaw+8bsKkkVX2SoJoKzWs97y1fisI+YH+PrzLUV3WiCwn
	 M47KIzArMiLteBrPw8RAqHJFvET6HIO+1Sjw4HSbb9+HXn/M6vUmTClHGfGy7iQdAS+q/
	 5u4XNBKoPnM203GsOsze4vFl6kY0XGK9am9LMI61TF9l5HksfwcbCbiHPWs8foBsuzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798226940;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HmrV7YKaY3rShHIAChLEqGxu0jqxLDbU7IAZ8yy0KwU=;
	b=y/YrMTHOeTSb6aEu1djt9jefHP/LwhhAW7p76Sp8QqO/WcUN5FQO/sCDa00e+f/QG8kl
	 KTDBqj7EOCOi4aWvwm+o9oJWJoRdNGHUg1VX78ggLmnwJW3yAUIQMuaKEa0cfcWNb30xL
	 9FKzJQPZxOoWZKzxAosKpIsVU5xlYIYEQ+Uvc5pjJzNcou29CWV+hmr9NVqlAMp2qzwDr
	 pwRy67EZ8HG2tKspchNyzuPDZMGgnDFiI5+C9Kv15b8x7/7CKVHkbeL8oFATHb5ksKRwm
	 GqP8eXnY37ohYTP7kewxpsYRVVS4iYuWpKe8RJ/+xmqCUuBLcqVL1pF19miC9SFo+YQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ir19mbGe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DB7606A31F;
	Fri, 25 Dec 2026 19:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ir19mbGe
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798226939;
	b=ojw2stZDNkwxndlW6jdbgV1o3pQDC/UIxW8KdfuKCy6VHUeijNhhAW3tt6KPHOy3mDza
	 I6/HOv7MWr4WzvJaj9+kqws2195BPxvqs5g2YcFspZ2z7ydqGNEZFjqqFZDwfFg1kczM1
	 4AHyfvOvJV6sEBCNfErzDeQXiLc25L5EctsBuGA50zjdTn1Xh8OlBwqsmPFVtOfBX8n5J
	 l3+PPtugSKBHFSmJOzDO7uj1YC0ddQDV4PLlK0NHWszVo4vdQDXhwxejs3H4DMNbR9QVO
	 jAsU1ZdtMmZQi+TQN08MTvrjpMxo0Dg0EmETHASHvOE2wGnCPIrmYw4hwBcwkiXaJSQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798226939;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HmrV7YKaY3rShHIAChLEqGxu0jqxLDbU7IAZ8yy0KwU=;
	b=AN5uCpJZW8gmOlXlBGrC7e0cNp2l7uwfj3nSA14w2tNUQj51A4+M/+TYlaHSClG/UUDD
	 JbANrCu2hurGzHOa+tQyz3oaXWTEaCsGOVL+iH9s3Y+A1HtxQ/iprITz4eHBwagLL4ZRQ
	 l/6ILdu/IRCTQHV01k+8rZJc6ROz5O+AZL7dMKcd5RM51dY/qvzGU0E4s/tGxjbd6Glsa
	 tzQqaz7xTVx5ugMxLeq4RtMIi68d4knZdM5luMdGV1tZhtJnhgCGzhWneDksR8mC3Gnxx
	 aFkeGUWQ2y+Vzb5bVmupNmmne66qlW8sGqqLucWuKyUJFiFc1nNAQ5kD0UjCv4Qmq3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CB1BE1F000DB;
	Fri, 25 Dec 2026 19:28:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798226939;
	bh=HmrV7YKaY3rShHIAChLEqGxu0jqxLDbU7IAZ8yy0KwU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Ir19mbGeBq2r5cMpWDim/91j20keh0YYQqdmBT/da2uAxYToeVImUOiAX/lygpjUx
	 HzSeb5KBEJ3krEiiUMMfmfaKPWQSEPhawNzvyV0KNdIiJHIAFW36EqnVnaMbFZMnC4
	 Q6Xb6ywKtLPrrKw7C+mhFt1NE82BgGrF+kX6O0yNEE8RBt1y5o2THSDeg9jjnJpm52
	 LguSt5dU66TSp8qPJToQOXuPu+9rN3vaOX06AeXoRP4UmXAc1xm4Mp9t2Ft1M8bQer
	 uape0kQL0/Q9tAFM0WyydVeg+osX0KSjpQLY3EBgDctP23F3URdlS0Hdzf/kOvcQR1
	 N71b8gRFMkxtA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5671957A48;
	Fri, 25 Dec 2026 19:28:58 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Date: Fri, 25 Dec 2026 20:28:54 +0100
Subject: [PATCH v2 2/4] power: supply: qcom_smbx: Factor out
 smb_init_regs() helper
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
Message-Id: <20261225-smbx-dcin-v2-2-fc07f2c9d1ab@ixit.cz>
References: <20261225-smbx-dcin-v2-0-fc07f2c9d1ab@ixit.cz>
In-Reply-To: <20261225-smbx-dcin-v2-0-fc07f2c9d1ab@ixit.cz>
To: Casey Connolly <casey.connolly@linaro.org>, 
 Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
 devicetree@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2315; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=dJTIRtnmSOh+L8K0RfgHLpk17ZzJ1FvnK1D0cIshr18=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrLsP3ywek38DxWw2QHcS5lUTX/4Zh1+8a7rULn
 t2i2aMAeAGJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCay7D9wAKCRBgAj/E00kg
 cu5XD/4yCp5AjJjKd4Ci0Mpy9lOdNJnBLlr2uZBaN7N+a+yt7JUSBpG6pCzRqOfSeN29n0i1BI0
 xlegqGgCMIsFsXIObgW9bhhf9GVCOaGo61mZHKIFJBMfuuFZLzKNMrnfCtIRDBs17gzhp+mKpRO
 dga8tvoS8KnAE1DlX37LeeO2rwy7s/QPdyU9zyqSZGJ+93JGUB6OAz2BpNR8SpJG18SapH/+nYm
 Vhdf+RWlPmEWLZpo4K3JiNkKfvMGAeGp/mlLvUbnDWMuyakxf8bKn6/t6OJ5PQV43cLBGadFJ3o
 7WnSZQd74A0/Fifmk8a9+n1sDWdUKYgVWyFOXPeuXlJUnRHCwcr4pgaxizYsp9XPUhlLT5Tp3AF
 Jw2CDq9msp44AmVtb2v3Zem5IwWRqQR95rOXhD4N4N3A+oXOHInlAce5lx+Exgq5gpDfPnFV7G0
 mwei9xaMAjmq31pNOaXOvut2HsoTgGcN6dsbE3Vdob91YA+BWU2BVsIVF08jb+bPfl2kQdbYads
 TDpHTOLy2A+cNRDy9a8KYQDdQ7rLLFqHn97jaKiqVasPlX8Z/jKjX5lu3l5KWDewKAJc8k6jZRK
 1K1DQkQ/X6PuEjppc9bTZaSKL44grr+vP1jOiyUkaCnNBE+JK2wYb+EQ/BDXXaIB2NMIQ5iIr5Y
 SkRiw8DcIRKCxwQ==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz
Content-Transfer-Encoding: 7bit

From: David Heidelberg <david@ixit.cz>

Extract the register-sequence loop from smb_init_hw() into a generic
smb_init_regs() helper so subsequent changes can conditionally apply
additional register sequences (such as DCIN configuration) without
duplicating the write loop.

Signed-off-by: David Heidelberg <david@ixit.cz>
---
 drivers/power/supply/qcom_smbx.c | 31 +++++++++++++++++++++----------
 1 file changed, 21 insertions(+), 10 deletions(-)

diff --git a/drivers/power/supply/qcom_smbx.c b/drivers/power/supply/qcom_smbx.c
index a4f5ffd3cd6e5..fb6370cff1398 100644
--- a/drivers/power/supply/qcom_smbx.c
+++ b/drivers/power/supply/qcom_smbx.c
@@ -885,36 +885,47 @@ static const struct smb_init_register smb_init_seq[] = {
 	 * and prevents the device from pulling more than ~1A. This is done
 	 * to minimise potential fire hazard risks.
 	 */
 	{ .addr = FAST_CHARGE_CURRENT_CFG,
 	  .mask = FAST_CHARGE_CURRENT_SETTING_MASK,
 	  .val = 1000000 / CURRENT_SCALE_FACTOR },
 };
 
-static int smb_init_hw(struct smb_chip *chip)
+static int smb_init_regs(struct smb_chip *chip,
+			 const struct smb_init_register *regs, size_t count)
 {
-	int rc, i;
+	int rc;
 
-	for (i = 0; i < ARRAY_SIZE(smb_init_seq); i++) {
-		dev_dbg(chip->dev, "%d: Writing 0x%02x to 0x%02x\n", i,
-			smb_init_seq[i].val, smb_init_seq[i].addr);
+	for (size_t i = 0; i < count; i++) {
+		dev_dbg(chip->dev, "%zu: Writing 0x%02x to 0x%02x\n", i,
+			regs[i].val, regs[i].addr);
 		rc = regmap_update_bits(chip->regmap,
-					chip->base + smb_init_seq[i].addr,
-					smb_init_seq[i].mask,
-					smb_init_seq[i].val);
+					chip->base + regs[i].addr,
+					regs[i].mask, regs[i].val);
 		if (rc < 0)
 			return dev_err_probe(chip->dev, rc,
-					     "%s: init command %d failed\n",
-					     __func__, i);
+					     "init command %zu (0x%03x) failed\n",
+					     i, regs[i].addr);
 	}
 
 	return 0;
 }
 
+static int smb_init_hw(struct smb_chip *chip)
+{
+	int rc;
+
+	rc = smb_init_regs(chip, smb_init_seq, ARRAY_SIZE(smb_init_seq));
+	if (rc < 0)
+		return rc;
+
+	return 0;
+}
+
 static void smb_restore_charge_enable(void *data)
 {
 	struct smb_chip *chip = data;
 	int rc;
 
 	rc = regmap_update_bits(chip->regmap,
 				chip->base + CHARGING_ENABLE_CMD,
 				CHARGING_ENABLE_CMD_BIT,

-- 
2.55.0


