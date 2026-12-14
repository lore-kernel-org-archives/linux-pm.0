Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797232981;
	b=FFLvllfOh7G4vCdiN8tMOttA5kFjNpwCZ/2bVisxFSpUFrU8Ae8WWVf9Pl8UO9fso1QD
	 newBavCyh9hoV0n36YHxf2BBvPD8gz/13/pJsTtcHsPHvbm9u2GIlpp+aiDZUsB0zXUXE
	 NWys/++weQcPtFTxBHNXNxTMT2WnIKhIKiXc2645mmc9b6BfzXKd2+GDfXpdgrqSJRf7d
	 roXgKihyTglC2T2cS2wRjMzxBEjJRZOUj63Nx7BAv5FNfA10GbeUUCkgRlLGNE1EVd9MT
	 VywxPoyBxYclv2SnApMUuG1ICkjMJNI2tghx5ZWNR4Du1SAJSEGJ6DePtSZ//VMPlTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232981;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=uQ7RjQX3ITIK6OEQZ2LD+WYHHUdzefcct/TuToHOXx8=;
	b=mGtn1dLlfnyUNXTUY05Frobwwz88YGQtMShS50zNPVO+vlN5/2FYOfUiqUDXSSvpLNE7
	 pt5lSYr1+1g6vH7dQr9XKYKY5gcUJ8rnDGzf+Or282tCujfVH5cHMgOpF+UUYilRAVPHA
	 kmZ1RbtBNHZKJS+m4p/arJ1t2BRAUcIAszDrEScwOQo98BMk/BGCR/cyZHdmQ04trGNhx
	 ZRUmluPapl/nUBUnD5s8H34qQV1xpsRr/8FxUrCHN/YD0Wfix39zw/kXTQfHcVTIiFcog
	 Ev05dgH0t3VjSvholRNaHdmp31jwGwOu4Zgk8AFRiFdVF0aPFRT/8oZavTyQAC4zBFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=NXkoBqlV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A401E606A31D;
	Mon, 14 Dec 2026 07:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A401E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=NXkoBqlV
ARC-Seal: i=1; a=rsa-sha256; t=1797232969; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=Q/sIf2cA3pcL+yrNlrRo8LhRHhhFc7UBFAKQGBeXjizuz7EiXtG+duZnsysixKefHTcokGdbJcMpCrfcov0aolusDeRz4N7YbQ/toTzfzGEojS/IrakeXv80ekxoHnYXWlIwoEdF94Uz9Nbl3VXGRtwU2+pru1guCBhFYIUALiI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797232969; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=uQ7RjQX3ITIK6OEQZ2LD+WYHHUdzefcct/TuToHOXx8=; 
	b=WEuC79EHzrE8tkOxvFu6PA1nu1NA8Q8tdcz5f1QwEy/2X3ExkF4iuSFz1xyow+6nlk63vVcfIZT9nU3yvlCCWJ3pVfLrgbtRLj9Ku70oW2pnGD8m4/lwk+tJZZVFbzCf6FCnUfaaWrJaukWYadVCDjwXHL5CxxCvQi2y6wN/wIU=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=NXkoBqlVJxQyi3egLvqdmNX5x8vbWLa++0XGROE119ebbpRkHvaKXhRqxWuKYzDmSIlApHhcIu8uZ494fZkgsZs4uAMbN0j6W9md3rrMA4IWEN+H6D1pPfNcZ86vPJEPMwhqmnI+q5v0n7kVSV5wFFxvsq7gCETrgPYG3j2vvqQ=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=uQ7RjQX3ITIK6OEQZ2LD+WYHHUdzefcct/TuToHOXx8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797232967426528.1028284261058;
	Mon, 14 Dec 2026 12:52:47 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Date: Mon, 14 Dec 2026 07:22:25 +0000
Subject: [PATCH 1/2] dt-bindings: power: qcom,rpmpd: document the Camano
 RPMh Power Domains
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
Message-Id: <20261214-camano-rpmhpd-v1-1-1bb34ea7914a@inferno0230.in>
References: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
In-Reply-To: <20261214-camano-rpmhpd-v1-0-1bb34ea7914a@inferno0230.in>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-pm@vger.kernel.org, Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the RPMh Power Domains on the Camano (e.g. SM7550) SoC.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
 Documentation/devicetree/bindings/power/qcom,rpmpd.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/power/qcom,rpmpd.yaml b/Documentation/devicetree/bindings/power/qcom,rpmpd.yaml
index 663baae9cc64..3875bc67b72a 100644
--- a/Documentation/devicetree/bindings/power/qcom,rpmpd.yaml
+++ b/Documentation/devicetree/bindings/power/qcom,rpmpd.yaml
@@ -17,6 +17,7 @@ properties:
   compatible:
     oneOf:
       - enum:
+          - qcom,camano-rpmhpd
           - qcom,eliza-rpmhpd
           - qcom,glymur-rpmhpd
           - qcom,hawi-rpmhpd

-- 
2.56.1

