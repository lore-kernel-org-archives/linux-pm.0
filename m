Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474695;
	b=3a6ct3e8AGaCM2woOINM9jBEVm3KUzaMeJx1kUxrRkViN5OfdIv4pX2rSecoeuCZH3gJ
	 QjJL4Y7faEKXodLCnNRAjS+Y4wrnxwA+zvIb9A/edARkA187/CTwqgffKdJftyBgdaNAP
	 KVARjB7619z/YuOvyDko3SBiRucEj61n8lso0MIs9XIHb2bOjj3bxAIpwtVS6Kfp0Yftd
	 7kjSxXgT5cTxQ9Q00x4BCev5X2Y66x1uVjc8tNFkBBcH36IVU11JccC8weY6YA3XC4TY0
	 5Xjwk5GM2jDqwSLJG2Jp+f10HSif85702yi3Vj2oa1zYUJhDViLbiybUippHpE91JAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474695;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ZoKSJ6L+ExCrI7AbDim+haSy8E+zmRCR3eVM94n/THk=;
	b=ORsH/S3bf8hxOMkNi5SgxBlpJrQJpGLa9eHpQoV4t2/dLIDogS21SueRIJxbGZCh79pd
	 JrFrGW8JyrDJ+Zxo2JkSc9715VnOF9pgBnmanh2QnXYsrmxEol0Kd3zdwZIopweYNEAfN
	 v5mSeZVrw2I+jDh9p2/GJpuYd2MWB4LT29H32suCHcR+iZHFc6RDadREeE4dKB7pGBYdE
	 ocL0hCKMriPblydJ8dkSLMvOdRmCgxzSpwIHrqjD/n23EhkiMvjzhD1xFRgVuQz2TFbQj
	 2dyyyubkIq6VPFuupBStQP/eQjGPEd4HFvydkyW3B3HqF0QMKPGCoKv1y7d0dHR6osg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=P9ZYdwf7;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C34606A31F;
	Mon, 28 Dec 2026 16:18:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49C34606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=P9ZYdwf7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=ZoKSJ6L+ExCrI7AbDim+haSy8E+zmRCR3eVM94n/THk=;
	b=P9ZYdwf7h7m57i5oomnq/T+9PgWIdQv6bJkoGsNuvgVp2CSo0pJvg97+G7ioCa
	6uh9lAo43PTqTrEGghMQeCZxphkG+LgxBjKbQj+NVI1ijzSpQO8v1FrmEKJFeKBo
	nLicBdN0nwMcbUtfSD2QMv1EKHnuXP5VcXh8x9BLVVuiA=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgB3ohm7izJrBleFNg--.23596S2;
	Tue, 29 Dec 2026 00:18:03 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: andersson@kernel.org
Cc: konradybcio@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	sre@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 0/2] [RFC PATCH 0/3] power: supply: Y700 PM8150B charger policy (RFC)
Date: Tue, 29 Dec 2026 00:18:02 +0800
Message-ID: <river-v2-06-power-y700-cover-20261228@163.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PSgvCgB3ohm7izJrBleFNg--.23596S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUca9aDUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7Bt4fGsyi7tsFgAA3g

This is v2 of the River-authored series. v1 was missing
Signed-off-by and had checkpatch issues; v2 adds the
Signed-off-by, commit descriptions and checkpatch style fixes.
checkpatch --strict reports no errors, warnings or checks.
Please disregard v1.

This is a corrected series containing only patches authored by River Zhou.
The earlier mixed-author series was withdrawn.

[RFC PATCH 0/3] power: supply: Y700 PM8150B charger policy (RFC)

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---

