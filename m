Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797234383;
	b=U6qO9JuRolG5m1w5sWyrXyuZBef3L7R7Hjchrv8i7bna1W9friThU1huNWPxtUWOWGWQ
	 F8phcSqInIuIUEFCTSbQyUUBgRF8ZMxOuSek3jCZIDOgg7i7wcMMhkx/wrTaRr04T8zQ+
	 KxsH+xnOGeXELlz/er0Idws3uggxCUcvgSlCDQt4Aq94mFRva6WNm8qwXw2V879Ijf4Or
	 e7SgKHrLfdFw/uFbd+SAc9M9IagTbBtHOdgWvApsJwnG3ujgZaROeDxg277sIhfj9hskk
	 NrJgl00anf7FpXaY6nclnHgpT1FnThpJ78qyAbssd7mZncbg6am2YJMw+dZV9SBUoGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234383;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=Q2WSqSBILgTnrQJ96yYi6I/XMFhJLO5fOrEIuEDWe3A=;
	b=1FMYlQKQzGzF/bjDFJXw7/XjUkYI8OognpiMVl6HUmqzkZM53MocaTSy9aQdcwl+6eZJ
	 JFehCfjnkEFYniO0XS4JRAPiQ3VVCso+Memyl/35T9xqLwI4jlaF2/zIb7NpOlnZzbl/P
	 GHFYxhHTzNeMJyOYcbYdrh5D+Hu3AsIVtR8GUkTaKnGn6/dEucfwQdvLaSDolILeXKToe
	 v+9K2GZbAC8/x6yIhR/UgeBATqH85Wj1l2dWpf2aRTazPHE/WzzX+o93Kc5PciN2psjn1
	 +rD1vwPwjfsfsrfsOUIa0KGDB+5uqlPMFI7dt3bnB89Q+XsuzS2yIZk+dKb9vUVhgyw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=HeBf5hVQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900F4606A31D;
	Mon, 14 Dec 2026 07:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 900F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=HeBf5hVQ
ARC-Seal: i=1; a=rsa-sha256; t=1797234372; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=FB2MzRJTYiJSZWTMd2lB3cFlIxZkl5anDhGb8ecrokG45b3Tcx8Ouq2Kv5yjk7b29VG3HL/2Jyy1d+SfUuAml4S2tGcRkLNAYF5AHUnEA7Cu1CuK9Yvj0BuNhxb5aZU/2d6Dj0hTO8d1Dkt7U2KJNffNpkBd7SJaF283lu/iXMM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797234372; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Q2WSqSBILgTnrQJ96yYi6I/XMFhJLO5fOrEIuEDWe3A=; 
	b=M0Zee1/CsmLtsUUkOqWZgNXO5aeO3YKaDDIYPRdktflhmenXFQeUA4Gcu7AOqqdN5IuCZfDYDzGUMDMlXTGejkwvNX+CVgjPrTDNbLdrjXDZribfdcnOWfvIk9Zz5ruUVdqQJvN820ilGexWQJawm9303W5KFz8QUDjxMrku12g=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=HeBf5hVQpNqEOsK3Wokw3j+B+nrMKZhA8MhJZfv5/4zeIsiFJz8rbaElkHRPFVUl0/8ck+dGG+wSs/vyYQrZFXGaxN1ZZyrykyhtFVY0Qd2tuHkzoBgddgK3weKcbkbAGcd8tJZsUgbkYUpJY5HCHHN+4yyBi4leLmzAXJdM4Ic=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=Q2WSqSBILgTnrQJ96yYi6I/XMFhJLO5fOrEIuEDWe3A=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797234371498643.9578174455883;
	Mon, 14 Dec 2026 13:16:11 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Subject: [PATCH 0/2] interconnect: qcom: Add Camano interconnect provider
 driver
Date: Mon, 14 Dec 2026 07:46:01 +0000
Message-Id: <20261214-camano-icc-v1-0-c033a3a011a0@inferno0230.in>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12OzU7DMBAGXyXyGSP/JbYjhHgP1IO93YWlxAE7r
 ZCqvjtuy4njSN/Ozlk0rIxNzMNZVDxx47V00A+DgPdU3lDyvrMwykzaaCchLamskgFk1D65YEf
 aoxP94Ksi8c9N9rq7czvmD4TtavhbVPw+9i/bfSZyaihhXRbe5kFBIh8skbbkvTMU9KSip5gx5
 WBVb0hjDPaqWrC1dMubh6f/dfB5kCctlXRT0BFA00j5hQthLasyVj1yeRa7y+UXvmMUIQABAAA
 =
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

The binding example uses the GCC header from the Camano clock series.

Tested on the OnePlus Nord CE 4.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
Aditya Choudhury (2):
      dt-bindings: interconnect: document the RPMh Network-On-Chip Interconnect in Qualcomm Camano SoC
      interconnect: qcom: Add Camano interconnect provider driver

 .../bindings/interconnect/qcom,camano-rpmh.yaml    |  136 ++
 drivers/interconnect/qcom/Kconfig                  |   11 +
 drivers/interconnect/qcom/Makefile                 |    2 +
 drivers/interconnect/qcom/camano.c                 | 1860 ++++++++++++++++++++
 .../dt-bindings/interconnect/qcom,camano-rpmh.h    |  143 ++
 5 files changed, 2152 insertions(+)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261214-camano-icc-917a4835fde4
prerequisite-message-id: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
prerequisite-patch-id: 6b773a8c720213a48612200afca8e92bc2a54f45
prerequisite-patch-id: e269bd21662f9796ef2d3efb5e2ddd69fc9e4d8a
prerequisite-patch-id: 99651a92d22fbaa9a913a30bbba04ffb05634467
prerequisite-patch-id: e5ec8e65ea24ad699acd4908fee857694d78dfd7
prerequisite-patch-id: 93c14a6e995fd728c4c2cf7538ff815981fd7d89

Best regards,
--  
Aditya Choudhury <mail@inferno0230.in>

