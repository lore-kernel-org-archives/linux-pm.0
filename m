Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797338889;
	b=YCRntRqh5mPQ+leRvBtzX5GO1NlOMAjCV6NVioIoHMoFMyXFEaMHe8hh5h/jEQMhvC/G
	 LzLAXbc1qfn2n/DXD91ktQAc4ObgFr+cDpWOuxNIlEqwE4kRNl+ADHjYbNXLGCUANPAJH
	 /0StBTBvZrOhvEWENJuxAcqVs+XvJ0om5NUduFMcLhIJ1ZxKPywvw3kXUK8S52wyMStdZ
	 3mebexZ1/vVC6Yqj6MQdDWGyGew9eaX48USjVmDwdcXA8/xzdiYlXVd9n9c100WU9gLM1
	 X7kblq6M+2ormRL9O+IUPJvtcg46faF3lFcR3l9KZYqOVUmY8WfD+ecVrf9GMT64cCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338889;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZUOa9i16YSJWsYiyrBlQmHHJquisWSbeT85EjSf1c18=;
	b=oAQmpoBuKP+OvC3d9mlq79Ylb8Lnuk+1UausPkyEbGAEV9Nnur7yIf1gi4m5wF7J6JCM
	 K1kWFHyEgD11C/G6CcKFs8AwruLRbCYpXFB8K5WwJcjIXQYZ+ygoj8Xc83SOlyArb4O3E
	 6t7nAD02OFXGm+KheXnRd7H0ehQHH+RojQ6TKjeb+RU3uUB6nISTZyCaNFCT0d6yrlGC8
	 Z+jkQyd6j2C2MJhUvbW8SQqZrGf4qiwEJNn5VDYb3a3baVZ7AZA7unfL+LisnrUT3+uuy
	 IMus+BKrju6GiCd0s0iB5Mi2eP4DTPY3+d27ItSJFANj+TzWnhHxSdPM4Ot2Wz0VHGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BM3+srl/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47EC7606A32E;
	Tue, 15 Dec 2026 12:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BM3+srl/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797338888;
	b=zn7713hsYqFNbCv+MyyU5rN0s5KAmYKX8KVuyX7FRooam+ExDHpfufC8DuXIcGh2qVTb
	 w8k4CXKqpsIjIFP4kheB0iwrIrNcQQJQ5cuT0p210Z+5z66LtfixwAHzOPBP5VH7zGqCx
	 EkwmaPQ3+QZMDvvR2uF2wOYhe2LU4+lbLSwcwSQ4d5mO3NEl4NPX8A8EIxBY+rThOeaoq
	 d/1BEUZLroNi125+MQE/tgMRYnh76JDHbMaf5Mu1zjhlitHPMJT2at/jPSobJoO3NPPj4
	 Ie0CQumtMfgjCVLLiA5OXTTxLsZaik8VRV8GuPnYa6PpK7gb7JCtAkBLsS+ckU8aesQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797338888;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZUOa9i16YSJWsYiyrBlQmHHJquisWSbeT85EjSf1c18=;
	b=eM3q+r5E/8HspLENmfJaFYwNuOaeNs4N4hOHz8+wTf6JcHGYkKRWNX7WVa2yAICT9Sf2
	 CPgBtyveK2FT0G3/raQ4rBxRMJhCDp3v3l3cS9Z1LYjCr49UCIR6svKOdAWQarkeTxsBG
	 l9S2vAiSaBUzWQJPYZSGVmctScr7t2aN8htSq6BHORMGEeqzG2yuwxO5lVprhdK5b2QkP
	 M2O82UdLkvGg9cCgvcYcL6nasecvpgcc2PfAQlG6SQZgB7xXDYUmjeZ6rFG6HndjwCiwI
	 4m+4KmUZ7f11OCKNUf4DV0N5Br+ZHAtbtMsIGLTlMYsjRQ9pxOaK1cuolrw6MQxEg/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 44DB51F01568;
	Tue, 15 Dec 2026 12:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338888;
	bh=ZUOa9i16YSJWsYiyrBlQmHHJquisWSbeT85EjSf1c18=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BM3+srl/wcdyRlSkdBcApO+Log0V+eiqql10VlKeGiPLBriht6FuT+uWoIVFHHS30
	 NdLfnwtvT3X1Bxru+w1b08anj1EXBN7kpzSAbp+pIRDG+tUNh2mwL3ddDfC2bvckDK
	 MUV0av6HjWbfdCcE97KK4ZOq2YQnv2KM1MbyXRTcWxpUlax4BoHZ84eVRnCLUvRr+/
	 C+P7HvhQyPGrNl/e+sTKtzK/MiwaZjcQnu6QD2lUsIVDfZP0vHcNEjxt4qTPktQcLj
	 CtjwWbvPyuv45LEnC5wy6Wul45UMKrAROb550k+oEMZEW1ZDl4vynPpDrtTLzhQVpT
	 dzREKw03aIkAQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CFED85413C;
	Tue, 15 Dec 2026 12:48:07 +0000 (UTC)
From: Minase Ray via B4 Relay <devnull+nemu1.2500.o.o.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 21:48:08 +0900
Subject: [PATCH 1/2] power: supply: bq25980: Fix minimum BUSOCP limits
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
Message-Id: <20261215-bq25980-input-limits-v1-1-cbf56ca8fedc@gmail.com>
References: <20261215-bq25980-input-limits-v1-0-cbf56ca8fedc@gmail.com>
In-Reply-To: <20261215-bq25980-input-limits-v1-0-cbf56ca8fedc@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org, Minase Ray <nemu1.2500.o.o@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797338887; l=2405;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=cr3sC3Z6K2j4htK9ny2xUlyhR59ghz07TmZVyl18Uk4=;
 b=89C2xl6FHytLTNuolcluIKYeDluuhFBBU1irz7+wdGWhYx7vnqVH6uqUjDioelQPbJ82R0FH0
 9kT2O3oC+ZGB/C59bzTZ8wxwjT9eTkBrT9yLGnnRQ8Ikn09Whxb3W3I
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-Endpoint-Received: by B4 Relay for nemu1.2500.o.o@gmail.com/20261215 with
 auth_id=1884
X-Original-From: Minase Ray <nemu1.2500.o.o@gmail.com>
Reply-To: nemu1.2500.o.o@gmail.com
Content-Transfer-Encoding: 7bit

From: Minase Ray <nemu1.2500.o.o@gmail.com>

Several minimum input current limits are set to *_BUSOCP_SC_MAX_uA. On
BQ25975 and BQ25960, the default limit is below that minimum, so probe
fails with -EINVAL when the device tree does not set the limits. On
BQ25980, limits below 3.75 A are rejected in switched capacitor mode,
including the 2 A used in the binding example.

Use BQ25980_BUSOCP_MIN_uA, the lowest value the register can encode, as
the bypass limits of BQ25980 and BQ25975 already do.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message.

Fixes: 5069185fc18e ("power: supply: bq25980: Add support for the BQ259xx family")
Cc: stable@vger.kernel.org
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 drivers/power/supply/bq25980_charger.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/power/supply/bq25980_charger.c b/drivers/power/supply/bq25980_charger.c
index 57e9ffa3c..a024fec02 100644
--- a/drivers/power/supply/bq25980_charger.c
+++ b/drivers/power/supply/bq25980_charger.c
@@ -963,7 +963,7 @@ static const struct bq25980_chip_info bq25980_chip_info_tbl[] = {
 		.regmap_config = &bq25980_regmap_config,
 
 		.busocp_def = BQ25980_BUSOCP_DFLT_uA,
-		.busocp_sc_min = BQ25960_BUSOCP_SC_MAX_uA,
+		.busocp_sc_min = BQ25980_BUSOCP_MIN_uA,
 		.busocp_sc_max = BQ25980_BUSOCP_SC_MAX_uA,
 		.busocp_byp_max = BQ25980_BUSOCP_BYP_MAX_uA,
 		.busocp_byp_min = BQ25980_BUSOCP_MIN_uA,
@@ -994,7 +994,7 @@ static const struct bq25980_chip_info bq25980_chip_info_tbl[] = {
 		.regmap_config = &bq25975_regmap_config,
 
 		.busocp_def = BQ25975_BUSOCP_DFLT_uA,
-		.busocp_sc_min = BQ25975_BUSOCP_SC_MAX_uA,
+		.busocp_sc_min = BQ25980_BUSOCP_MIN_uA,
 		.busocp_sc_max = BQ25975_BUSOCP_SC_MAX_uA,
 		.busocp_byp_min = BQ25980_BUSOCP_MIN_uA,
 		.busocp_byp_max = BQ25975_BUSOCP_BYP_MAX_uA,
@@ -1025,9 +1025,9 @@ static const struct bq25980_chip_info bq25980_chip_info_tbl[] = {
 		.regmap_config = &bq25960_regmap_config,
 
 		.busocp_def = BQ25960_BUSOCP_DFLT_uA,
-		.busocp_sc_min = BQ25960_BUSOCP_SC_MAX_uA,
+		.busocp_sc_min = BQ25980_BUSOCP_MIN_uA,
 		.busocp_sc_max = BQ25960_BUSOCP_SC_MAX_uA,
-		.busocp_byp_min = BQ25960_BUSOCP_SC_MAX_uA,
+		.busocp_byp_min = BQ25980_BUSOCP_MIN_uA,
 		.busocp_byp_max = BQ25960_BUSOCP_BYP_MAX_uA,
 
 		.busovp_sc_def = BQ25975_BUSOVP_DFLT_uV,

-- 
2.53.0


