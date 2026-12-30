Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619633;
	b=q7KvHGeYKY8cUSefBx8ET5KUFh+vqpm7VDTtlmYwcghLKRu2Bt/4kEfRdAHu3Om2+Wl1
	 79Qq3yLheZEibZsIxlVvw/RaOzPvNaiFQ3qZTRO64QJFZpBuj9IR3sInSU0/6XlCeux4b
	 J8NOQXPpoqUliJrMy6RFfb0YyfyxpXwfdyO4q4KjxbKN/Ct6xWJSKA8z3mgXB1fjr1a/f
	 1bRPTrLbBVcu+eyMes9g0m9Hv5sE0KKpzQeyJnu2+MH4Jr5JUw4uI7yKticsd5uJBBRhy
	 l4jHpFS5/HfowU764cb8gME9ubBUOiy/CuE2FgVaYdsg8ie1ksxCabImfDsQ0Vc1jXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619633;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=oC48+LYaaU03LSZDSFkLWieSGZQNTDBO5f3O4JljQ+k=;
	b=SJXyNdzpw2kHj9NwVDr0CwUw2bgBS9X6q7JvtrjH1030CG8AliJ+l7JcMHKGUNz1XHgH
	 2S5PvkPJvQqjp9sF8fYn9KtNmgsXWsDKnuec6DWvLIML8VA9pDYtD5srItO7H/2iDOT9g
	 PPYcGw8YJft0d6z8oPXBFTEIeLViVMH1DttMWWVnmNbEC4voEiKc8SjOXgCEyapiO0Q1h
	 zGbzBpnW9xg75MKWPMipprhNnrJPM3J5kkctnb5L7mUSqH2/7KRQBYGaznaJuNfE5ufXe
	 6bL6EnhjymQKStNxfOxzf9UgWapQs/3afbW+sDVpIL7lVorw3Kv0EGY6undeOsq0XrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PtO5Heqt;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACD61606A31F;
	Wed, 30 Dec 2026 08:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACD61606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PtO5Heqt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=oC48+LYaaU03LSZDSFkLWieSGZQNTDBO5f3O4JljQ+k=;
	b=PtO5HeqtVrHMQ1FnKWxTbwlT5p2XFRRQY1qWdVHNtKe1Wx+GFs7w7XcuzZjTmH
	OnuXrr58ujnv9WVaUJpn2sitDOzulRYEh86MBLKI8Z+esZQNjN+4X76WXn6qfBvc
	85Bj0mV4aznI7/0kaNDsI0K0PZUsP93TPQhfXyEpgfBk4=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3P6nfwTRrJ0cjSQ--.610S2;
	Wed, 30 Dec 2026 16:33:36 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: sre@kernel.org
Cc: pali@kernel.org, casey.connolly@linaro.org, linux-arm-msm@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v3 0/1] power: supply: bq27xxx: expose bq27z561 charge voltage
Date: Wed, 30 Dec 2026 16:33:35 +0800
Message-ID: <179861961588.18852.14684760817341920244@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3P6nfwTRrJ0cjSQ--.610S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Gr4kKFy8KF1kZF17tFy8AFb_yoWftwc_u3
	y7uw1xtw4Uur4a9w48AFna9Fs7K3yUGws7AayUtF1ayrWUXa1kCFyDu3Z3Xr1DtFZavr4v
	g3409r4SkF1I9jkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8QyCJUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7ACQlGs0weDL8gAA3v

This is v3 of the bq27xxx change. v2 added a new
POWER_SUPPLY_PROP_GAUGE_VOLTAGE property and a separate sysfs patch. Per
review, replace that with the existing standard
POWER_SUPPLY_PROP_CONSTANT_CHARGE_VOLTAGE_MAX property in microvolts,
read the register on demand, and propagate I2C errors. No new power_supply
property, sysfs attribute or ABI is added.

The bq27z561 register 0x30 is exposed only for bq27z561/bq27z746; all
other register maps mark it INVALID_REG_ADDR.

The Y700 charger policy will be rebased on the standard property
separately; the generic bq27xxx patch does not contain Y700-specific code.

Compile-tested on the Y700 7.3.11 tree (bq27xxx and charger driver objects);
the gauge register 0x30 was observed as 4480 mV via the existing sysfs
property. Runtime validation of the new standard property is pending a
kernel reboot.

River Zhou (1):
  power: supply: bq27xxx: expose bq27z561 charge voltage
---

