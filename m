Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607246;
	b=Eau1y1iFJMguU2WIkmSMA7l464N9ZNEanJBQ2FlJPr+w0Hp8zgtQ5Zjw52fEfvbdC8m+
	 3v17le2xwHVRyGWAg7hQ6qAkZWShTXCfJPHLMlQxQPondbKBz9haAsfxIn7lRur+sr52E
	 uTsmbrbBnMZSEv/OvugPnIcu6D17skbVZMhRrrBq+/mZdzRib1FQbBZdcC1Y3WefIKKMa
	 M+ikREp783j1SHHL/Ew37ETAh39mKXJIR8spVaHVl2OyQ9s4I54UHPcOwYZalQKVH945G
	 qHOZZnwUFx55TtI1iBPUbT5g8NwYzRoCbrnKoWNt0dbZSA4Pqp8upLtfXd6IffcDMjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
	b=JknJEPvT+60c9yCDgkc32PX/iw9nu6g28cS88gAO9hmxUw7PCXzVnoEL7DhAggP/fVZy
	 nA/T7yIX4Sib07nMlgTLadE47CRBbsIV/xGCUzgkye9CLhAIByjMhbYV1rpTOVPYHZQq+
	 pFLNWxNNi5Y0rX5rgwHnSI3K+ui+vndFiZn9z/ax7v/KNQax2qkpgtvr8lwgSrZrDjIuq
	 dkeoFaTjLaH+N3tlIfJaDkIJhPntGU2bNcAcOWn7Mu90agJrkk12HGJfvfdputlzaLzPp
	 iS3lu6uzjBXXa8EuVukbq369BBt3trKFKYaouLsF+x3Q8BuJs3K6lrxEP+aUB+1xBfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAc17tOX;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFA1606A6A7
	for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 15:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AFA1606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oAc17tOX
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f56797e5c1so5610725ad.1
        for <linux-pm@vger.kernel.org>; Fri, 18 Dec 2026 07:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607244; x=1798212044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
        b=oAc17tOXVa20IN32foKTYHqxOKybaFdcTtMo/SGMRgU6rjR6zc0ZcLNFNCrWqdXqbL
         RQopLCKvio6HA+mBFdpKKUpncIhzFDf8kk735O6CRdsUY7MEHUWCL2Y9xTrv4fCKoq1C
         /1xW9fLYUeJItrYlha0/Qoi69P9yeW9rxe4JS69n83hyRnfEiy6W9rPrNMFCWVfInX7o
         838UzpOL9/J39KL+MF31AO21B9FQY+AkFOxFSvaeipTk9mh8T0xyU9X0MCddnGpM7uyr
         ym9fF17vXHGQkhY+4JmCRqydCZeeE7wmsDY7JCAxb28OXZTHHgzNO+hiaFGqacpBhgiw
         2fKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607244; x=1798212044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=du9H4kO01Dt43ABjRckAw2gtAaH9SPWVQLEEoMjHeoA=;
        b=msbITfHqCUHilIn/Mjsks7udEkLMKsA4CXB9/MCvBQ0bBeC3FiDcAcPMETid3GcplG
         FKOuaxnNUdlofjKEHqrQrEG7yHqTuTVxdySQLpoBDCUwEVOVSVyNOJyhe/oc/NCJ6Lde
         Ao4PRJd64qDNZ/4PoUXkw9x7BFxgreCD03vl490H2omFQTJKa+SGH/UIxD7kOT6+U2HJ
         YWndkpjzdTrgLDxjEX6bhVvq6Dj4Vh0O+p+CqnX5xwpEnC4k2q+9ljCG0Eu1G/Rx4IZY
         sP8kmrIbPH2e+2tlGCiT5EPsmj85fNkF7MvXoOEyNPHjJh1iAiaPeZOPEm0YvCMMxi3+
         jl9g==
X-Forwarded-Encrypted: i=1; AL+hErEySEe5bCW/PdbWHV96q1vehyuAquxWbHJHuKx+VjSUpTFYrRWCdIDm+rqmhb5nDHtxNNEyVZiXsw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH+ddn70jFtEPithr6e6RcD7k47q8nbEeqS+VOo0weBUZ1duBPV
	gPfDPGCyJCvc/ZcVdIXN0fUZ+DfTE53hXqgR2C3HJNZwnq4zyEslpKm6
X-Gm-Gg: AZFdTZcHL2Mw8AofqBJzOdjQNS0iZXo6LGRHzpJJOjrM6APiuxZ1xyaPAPpht/Bn9Wn
	TGU3G/XBFBUZtqyZ+uGVfmz8q8y61HpA14gKmHpRlKBAK8jN9lSZPQLUXjWBiKh3CniS8GNRVho
	ZDryzV8/2nkEflLLL1iR/os28O4yVXC/08xcol2yO5P/jM0XdzlfnO0OneNoaiq4Lv3/bE3jmzK
	yYEDo2AD+XirUP46EtLJwB/v6mSeeFkWWFG8wySXZGBGcfCXlKiPK1uT5g9xuWe9+ssE2IAEIsi
	nv6TPZFMQ9LVbdog5+mIG1WoGmRtbzo2e0geqmEQjwoF+BlShmRNtEb6kYlM8DzR/cWyvmxAY6d
	PTiZI+itfehhcDxt/THBgHTk7EHVQ0Z4rIiFQMtXEei43YLj+Ool7xQxchRtAd8VXTTUym2kQnA
	+XnYRqjtkT7DZT/Jk3mz2u5nItHL2oZx19B3pEcK5+NcYhHdeLtAbRXPJrrG+sMqEQnZJQCF5bq
	c2heXMODyU11kuvQnfKFLQ2Nd7yPy4ywlzguY02omV0ye0I6sPRSQus9wEGH6vdjn7zbmdphZUH
	jIPEqIy9k/w4MFvd/O48lJTiuPERQVjR70P7pkvY7FducW0Laypyu/zsm5SE030Euq7Ns2qgoLS
	lXiKh8Pr0v5jYJueGn9BPl0d8V8y+XJ0VJuureWcSwHDM4qvi4fLlA/p4X4nX5miQD49ttD0k9R
	o=
X-Received: by 2002:a17:903:2304:b0:2e9:9a19:c43 with SMTP id d9443c01a7336-2f548b4e0cdmr55291255ad.15.1797607243503;
        Fri, 18 Dec 2026 07:20:43 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.20.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:20:43 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>
Subject: [PATCH v4 1/8] dt-bindings: vendor-prefixes: Add Southchip prefix
Date: Fri, 18 Dec 2026 23:20:15 +0800
Message-ID: <20261218152022.13561-2-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Southchip Semiconductor Technology (Shanghai) Co., Ltd. designs analog
and power management integrated circuits, such as battery chargers and
DC-DC converters (https://www.southchip.com/en).

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index a7d2f773df1a..dd07f2de251a 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -1619,6 +1619,8 @@ patternProperties:
     description: Sophos Ltd.
   "^sourceparts,.*":
     description: Source Parts Inc.
+  "^southchip,.*":
+    description: Southchip Semiconductor Technology (Shanghai) Co., Ltd.
   "^spacemit,.*":
     description: SpacemiT (Hangzhou) Technology Co. Ltd
   "^spansion,.*":
