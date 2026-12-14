Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797269786;
	b=IcQTGsc08rDUUqq5lT9ikGqB3/ZjI7B/bQxLpuxYQvPVn4jFd7Anu+n37UiPvI85RjNQ
	 mo1OiEfAJhS0Caara7RLCoy25cRWomZoIu+0ZCa0f2aXBCTkFUW9iAp4luD0jzQaTpuV7
	 wDDzRs353D+yTFu/22qJBT+t6hihzHIWh/yXt5oP2T67A2kgDacEqvOzdJxEFb4egw9sJ
	 jEv/7BiSwj1j0Fy7/YokFGZsORrsisEQJnTyRLQlvDRGvKvhbrOni/irSE3y2C0prK3cW
	 YSFCF/oroM373FqMEZIMszda6rQR1wttMpuKFx49qg3d3wk3GE3i37m75xYWlITP2nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269786;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=ER7+ah3cx/jSE6V9wLQW8IAvKtQaZ4453CReqMvhHCU=;
	b=bINZIcsh6q6LKNDWhJ3x8AgX2CNOKhpCSt6qkpyB+eFHQq7pD25S7yPO/H7bJGnEnRd5
	 KqVv2z60NyN4IgLnG8rvj5gfPVT63YFo1gwgVOZK2xoLNo4C2j2FBYVajkmpoxLIGUUpO
	 BIb9pyR/vgLKpN2o9FT5ly3jir4jLHUGy5mpWMCP7E2em3M2c4VGWcV8uer/raHS+RMgT
	 tNfbSszFPBnxi+AE/LNLHQHF0leMTP3OdKIUtydQls5yyI826SBIq3ukOcosuT5eaqs0n
	 ZR7TeIRxTzpTGPdpxroOqBxjJo1LlGXQEJxgT96FUW8KWfQD4TeUyL7F+H6wa0SlK+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=gXCQczRf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21150606A685;
	Mon, 14 Dec 2026 17:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21150606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=gXCQczRf
ARC-Seal: i=1; a=rsa-sha256; t=1797269772; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=b/E92msM22WmmNSirrFoxc4r3Eb1dOwj3lITzslXwOt2blWqpkwi70Ah8evn69SUj76S+tV2vmunOPLG4ai6zsstKLyiclPOI2S9V7aQsMT4tbR3Hp3PYshPv505FPcUPtDxaQq/MqxfHqeXJrWheXWkxRdhzVtyVpUgUB4FcWE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797269772; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ER7+ah3cx/jSE6V9wLQW8IAvKtQaZ4453CReqMvhHCU=; 
	b=JFNzyt3peobOQRp5RHJ8NETmMb8px6ws4SGwE0vsDS93ql68vsnarlGif5uryskWLIX1FYYId1ZNXHt7/QewPoYj2uSGs125+W5JY0xpFehg9fD9y3+m6oMPniG6jReYBao4GuFk5zTrRji8RAAJlaBwkUxIVsSXSETKyHUyk2Y=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=gXCQczRfaIxx+9ZCLt0Pikbla/V9EYB9oFU/kK4IARNuc6brC6jZvPZCeroB0HtYHQAPqZuLgyqwQdaGed5GRbrR9ExHxzkFI1jY+rXbjEYAmuWWvhm4b179rDRqyQXBUvrxbuEwRmfflEXYzL1Z9bM4fBANBLiM+yNjZYZ8rU4=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=ER7+ah3cx/jSE6V9wLQW8IAvKtQaZ4453CReqMvhHCU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797269770878683.2263387151593;
	Mon, 14 Dec 2026 23:06:10 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Subject: [PATCH v2 0/2] interconnect: qcom: Add Camano interconnect
 provider driver
Date: Mon, 14 Dec 2026 17:36:04 +0000
Message-Id: <20261214-camano-icc-v2-0-50874871a9c4@inferno0230.in>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Oyw6CMBBFf4XM2pqZFp8r/8OwqGWQMbHVFoiG8
 O9WNHHj8tzc1wiJo3CCfTFC5EGSBJ9BLwpwrfVnVlJnBo16TZpK5ezV+qDEObWjjS23ZtXUXEI
 O3CI38pjLjtWHU3+6sOveDV9H5HufV7qfrZXUhficLwz0Vv+uDaRQOTTGGotEFg/iG44+oDa4F
 A/VNE0vPEW8UNAAAAA=
X-Change-ID: 20261214-camano-icc-917a4835fde4
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Add the RPMh Network-On-Chip interconnect binding and provider driver for
the Qualcomm Camano SoC (e.g. SM7550).

Tested on the OnePlus Nord CE 4.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
Changes in v2:
- Drop the dependency on the clock series, use placeholder clock phandles
  in the binding example (Konrad)
- Drop the node forward declarations and order the nodes like eliza.c
  (Konrad)
- Put each of_device_id entry on one line (Konrad)
- Add qhs_sdc1 to bcm_cn0 (Konrad)
- Set qos_requires_clocks on aggre1_noc, aggre2_noc and pcie_anoc
  (Sashiko, Konrad)
- Make max_register the last register offset, not the region size
  (Sashiko, Konrad)
- Link to v1: https://patch.msgid.link/20261214-camano-icc-v1-0-c033a3a011a0@inferno0230.in

---
Aditya Choudhury (2):
      dt-bindings: interconnect: document the RPMh Network-On-Chip Interconnect in Qualcomm Camano SoC
      interconnect: qcom: Add Camano interconnect provider driver

 .../bindings/interconnect/qcom,camano-rpmh.yaml    |  133 ++
 drivers/interconnect/qcom/Kconfig                  |   11 +
 drivers/interconnect/qcom/Makefile                 |    2 +
 drivers/interconnect/qcom/camano.c                 | 1729 ++++++++++++++++++++
 .../dt-bindings/interconnect/qcom,camano-rpmh.h    |  143 ++
 5 files changed, 2018 insertions(+)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261214-camano-icc-917a4835fde4

Best regards,
--  
Aditya Choudhury <mail@inferno0230.in>

