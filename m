Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797338889;
	b=wG6N6/oZDy7Of2K8I0A8bSiuuyXi6xEtdLt25DcwLxHuVzVjMmgdU8yUZL4x6+sHSvcL
	 uxnnd8f3UNNE5Cw1ZUzsp92p99LI0ylfJOjQcB1ExXUWt3eh726TzJLqUY5A0fGRJ7R7G
	 2+H0WL7POPymhQCcv9fCRJfgWIdmNMQSI+rkkOcBECSpkUxFKC9gh0zKYwibhe+EooZTr
	 X6aYhs8mz2WxaxDyITOeIEfe6maEfbW1LW3G15zuQSY4jWvsOyKtwleJYtPWYE79vOD6w
	 2/QwAq9oLqYoA2CXBIA9/VtPxaqHpKRjvGcpT+tNEvW2jhBNUr3MUe5ltnQGLHR2gJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338889;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GtbKog2BTi2jhQgPLE9TJkk6q517k9dCqJpNjt3t8Js=;
	b=YCuRfXbG6xp7EXxt/a40n9vsrYonxemvZofQguxfffr3N4TaqfPEZ03V5u0djPfl9tVG
	 GIza/2I39dDv5Crd8u1rLTYPIn53Ka0XSNk3mM66L3hYIrjOT3jfi+3QGnncjiJx9XHew
	 n/L8id+3Ke5EdOFVYAERl1Lb1EVldWVV2w6jcv4W6W5kzejaCXQbqH4PEiqrVCI++PcCw
	 KxaCidVmTAnNajRYB8wd0Ggg3+pyytDA8X3uxNsO9TCUTSrJLLTzHfeJGr7eNaviQzIW1
	 o4Qkun+6/l/+42dkVEDJxeanraxpUpOKIAAz1l4jtIySYd4yA7YNX8N3EJejVJV5ERw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgOeaga8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26BD2606A329;
	Tue, 15 Dec 2026 12:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgOeaga8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797338889;
	b=wKVMPpTOZRCCCd/2LJmf1bNI2z46/239/DsFtEFoKzS2FMJSnfYUhOIe2ZQ9fKmC7tFM
	 TRKN9/jUnhtAGUnZlz/oMSmDYkQMUyT3f3INlrHum6qJBOR3cf1LxLryqDSwkyYgeu6+l
	 vpcTdOU9N8n5ekWfZlleoBmerYpn6CQwpQe7mpqELdhlI7GxJYpfhMbtyIqRBfiYc5z+2
	 D25JSimJC0bRsj9mGLDZwG4bRjDOOsOGnpXxkWxw28M9mS8HCwb1OFjeXAPwsltaSEEPK
	 ZKh7r/Vt3afyIs1lWyZuRCs7Afpv3xbaFvbXZfMjKyTdi9WpjIDrErtV0c7ON90QGBA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797338889;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GtbKog2BTi2jhQgPLE9TJkk6q517k9dCqJpNjt3t8Js=;
	b=LP2XiFqaINZk6+4WbUemzVLleqew3mvBV99C1q9UkRZK5oBO8m/haF+kgUXKZN6Klc9s
	 xsrg0cx7QJW9onsreIKMCsOJLk+6nKYonhFbD/Wh24vXuzSNXcx1hvIyiFjF38tjWBvu5
	 QkO71cJPV22wvKlpvv/Ib/bMBKVfhYqCHellB0dNCNstyf6PdDYhrWDxMxTUh4Mmlk4vj
	 kOxVpC/237p9p5Lz/A+4waosQjiOAO426jJnefOK14YszoSeciEIDPX2AqMLT8AE1PQNo
	 jAcnHt4nAtE3nLc+jrBQE/QB0ff/CWQeHetOKBkO9hU5w0nSqAGOWZ/qI1oiUPJDIOA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7A4CD1F01565;
	Tue, 15 Dec 2026 12:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338889;
	bh=GtbKog2BTi2jhQgPLE9TJkk6q517k9dCqJpNjt3t8Js=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZgOeaga8Gnd/Odqmn4aZmjzDbKA8Nlhq7pIoBOsTGYDIRPIuNm2kNkzzq28BinpfA
	 E0jfDpX0Uf/lBFdEYfQGIrVqKK7Vk5ihOoCo4mr+I00OO0Jh8ndMJ6um9nbblWzKwp
	 fD/k1eVpIVb6Wh62EMnOs6FFyhtYlzu2IwOAWwdA/JobTb2ptR3Pcyc2IK7/avOfT6
	 Hj7BX389AZ9YhSBOdAbT3ijlhY95QUpJEYbms7laP73xLjt3bEnSCH40pPHBY6CAhL
	 jLuK4Rdle8KTPdjtcorFDn9XAsAdQ0B0u7zX0d+JFZSWJmvcpquHfHssud0gAce1lt
	 ZM85jBE2oZiLA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1048E5413F;
	Tue, 15 Dec 2026 12:48:08 +0000 (UTC)
From: Minase Ray via B4 Relay <devnull+nemu1.2500.o.o.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 21:48:09 +0900
Subject: [PATCH 2/2] power: supply: bq25980: Fix swapped input current
 limit clamps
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
Message-Id: <20261215-bq25980-input-limits-v1-2-cbf56ca8fedc@gmail.com>
References: <20261215-bq25980-input-limits-v1-0-cbf56ca8fedc@gmail.com>
In-Reply-To: <20261215-bq25980-input-limits-v1-0-cbf56ca8fedc@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: linux-pm@vger.kernel.org, Minase Ray <nemu1.2500.o.o@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797338887; l=1364;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=aGUrYnjFx5WKcnTxdemSLErdy247VuSBYwOn+a1/dFg=;
 b=neW/nFxwTWaE1WO2vhQL4qu2fda67u7BFPTndYai6SxvKAs5sPbO34m/1sEz2s6lwKsVJFpsc
 kREigA5nuVYA9gLzw/oCXMrlr4eS9K7DxyQkt+Ne0YSw91lnx0EkujH
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=
X-Endpoint-Received: by B4 Relay for nemu1.2500.o.o@gmail.com/20261215 with
 auth_id=1884
X-Original-From: Minase Ray <nemu1.2500.o.o@gmail.com>
Reply-To: nemu1.2500.o.o@gmail.com
Content-Transfer-Encoding: 7bit

From: Minase Ray <nemu1.2500.o.o@gmail.com>

bq25980_set_input_curr_lim() clamps to the switched capacitor maximum in
bypass mode and to the bypass maximum in switched capacitor mode. The
limit can thus be set above the switched capacitor maximum, while valid
bypass limits are reduced.

Swap the two maximums, as in bq25980_set_input_volt_lim().

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message.

Fixes: 5069185fc18e ("power: supply: bq25980: Add support for the BQ259xx family")
Cc: stable@vger.kernel.org
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 drivers/power/supply/bq25980_charger.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/power/supply/bq25980_charger.c b/drivers/power/supply/bq25980_charger.c
index a024fec02..5a03dff6d 100644
--- a/drivers/power/supply/bq25980_charger.c
+++ b/drivers/power/supply/bq25980_charger.c
@@ -303,9 +303,9 @@ static int bq25980_set_input_curr_lim(struct bq25980_device *bq, int busocp)
 		busocp = BQ25980_BUSOCP_MIN_uA;
 
 	if (bq->state.bypass)
-		busocp = min(busocp, bq->chip_info->busocp_sc_max);
-	else
 		busocp = min(busocp, bq->chip_info->busocp_byp_max);
+	else
+		busocp = min(busocp, bq->chip_info->busocp_sc_max);
 
 	busocp_reg_code = (busocp - BQ25980_BUSOCP_OFFSET_uA)
 						/ BQ25980_BUSOCP_STEP_uA;

-- 
2.53.0


