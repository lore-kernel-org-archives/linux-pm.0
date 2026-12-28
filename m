Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462422;
	b=RefYWlw5U7Z5HYVlDbnJtPJEpRsqbHKpoM61eksszjKsUeNJHH1RHtFdvigns2a6ZE+g
	 XPbvUgYeCuSprSyE1HjaQfsXe/SZnKJs3V7n3zDuU5mXKRRU3fsMUFCbecr7ns2djFxzz
	 f4TKiJBlsBuf/cOopHQCXoCZHlkGh5S0IGVZvmIh7DJ8I+giDq1hgDc4DvdfdP4LkZo/y
	 FCbDvtWcaVxAR0Ic1lsPo0V3HX+nCLnjI3oeKSJLgAO/qqFkUWV7Yod2GnOqW1FCjYxG1
	 xvCSS6+TxZ2uTqthNSvZ2t5kYoKnNEFJHiZdkuoGVDePLzEbkrgkDEqr2+14c7GWDpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462422;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=JjmuYSpIwjh70/OgWIKaYe1BJWPDuGVY4IwxjEsdiD0=;
	b=HUo5j8w6WDiCfvkK1KCz8tNHM9epeNNc/+emPVnlwS4e/0/UY/E/5TrvW/VFL5XpWt7c
	 60nxWBVGZKqdSy2QdKlx/p27I8sMgNl2z5UvLuki1y6MPyNRqUEqbe2jNbtlOuSbgXuVV
	 5B7t2ChUFJG5BauLrEceBvLBPhFaf1Y/EshB+kGjxgJHoyzzD6D+ckm7vfoTFZFEJZ12f
	 qlzyce62oPNCCIvWfVOqahWK2ENOCO5mcRa/hwh8A9SPwUFUkD6euLkb9m2yDMO6NpNQX
	 sI2tH4JDzBIDwkJKxjQI1rX8aDW4HYHcuCvFpPc2/Haiv+6NOJ9+7HGLDiH/fnLVWRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YF61dC6T;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0C81606A68B;
	Mon, 28 Dec 2026 12:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0C81606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YF61dC6T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=JjmuYSpIwjh70/OgWIKaYe1BJWPDuGVY4IwxjEsdiD0=;
	b=YF61dC6TNP11gMcUQPAPuFjERALV/AltgaISp4z44MuqbHjdngcu+4srfbzTa7
	0So0++qhsdvm0qEO+ElRQ7KVH3/UIGkq6VLSfC4MCteEMhOTtRb50uWbiM5JZpR/
	ssFbfw+4XO7Qz3LyElaYz9V0/N+NAWY1MhmStyDH/spa8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3v0nLWzJre2XGSA--.4273S2;
	Mon, 28 Dec 2026 20:53:31 +0800 (CST)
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
Subject: [RFC PATCH 0/2] [RFC PATCH 0/3] power: supply: Y700 PM8150B charger policy (RFC)
Date: Mon, 28 Dec 2026 20:53:27 +0800
Message-ID: <river-06-power-y700-cover-20261228@163.com>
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
X-CM-TRANSID:_____wD3v0nLWzJre2XGSA--.4273S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU46pBDUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7AxxdWsyW8z3cwAA3u

This is a corrected series containing only patches authored by River Zhou.
The earlier mixed-author series was withdrawn.

[RFC PATCH 0/3] power: supply: Y700 PM8150B charger policy (RFC)

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---

