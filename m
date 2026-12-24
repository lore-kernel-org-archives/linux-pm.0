Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.187.6.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111372;
	b=enTnxoFY/wDzABhBje1Q5D2jVCcgMFuySZfa58vjzzoC9MXAXW5Tp+7xZQMzzHSpO/RM
	 BDS+ao3KHfhGqtiiKdpt+7mImjZt8RH2WEZh8UWFfp7tMUIJnArgAEkGJITMz3JjblD7f
	 boxOer16f9nAC8aWXrcYUR9UQePDQoW1yz0UweR/FuANZl7V/asjpZ+rGW905ej0TE/3v
	 Al4gifO/JMFBcw/S8gD6cgj7r96n6W7/UEhKyZ3CIMgf9wkdIt3SJrpZpbtiYIYRO51b3
	 2vEsf5vqdgjWxtsawQydjUffT4dK7EYnr+QK/tyDGIe7u/ExQ3byrvgVJNce3F89ccA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111372;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=Sc1h4z7AivLc/eFjm5xKjrXqB7MzGxkU4NO3nqP6h/U=;
	b=IB7UdSKHuLp1yf0HAdULIb6atBnQ1L2ghIvFg9wYJprsKL3EphXplI9tmLvePqKy89f+
	 YEASNh+k6uOln7QDYsA0+IZ8+S4igYlEcVY0UpdRV9XnjQib0Jd4+2lg5oq5jaZzavQ4i
	 WJgm3Tlwv2vaMu6PTyc4qXMsbyvhUJb+8u7svCCp7iLgaBhJwO/Q13xGu4sskDebq4Bd8
	 B9nmr7OznEMR13BJayTgFeXJ0tibcZI7BQVwA4hVPxW0cH53/UODJF09fu6E2cGyipjQr
	 SnTHG8axQn0whh/E93s/FFhpFcXFIKtR85AdqxzOjlgv/i6T+MDZHIGzyBxVc62pt+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=phytium.com.cn;
	spf=pass smtp.mailfrom=phytium.com.cn;
	arc=none smtp.remote-ip=52.187.6.220
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [52.187.6.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8DE13606A31A;
	Thu, 24 Dec 2026 11:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DE13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=phytium.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=phytium.com.cn
Received: from prodtpl.icoremail.net (unknown [10.12.1.20])
	by hzbj-icmmx-6 (Coremail) with UTF8SMTP id AQAAfwAXH8eEAC1rLCkXAA--.248S2;
	Thu, 24 Dec 2026 19:22:44 +0800 (CST)
Received: from WIN-B62RPRBL2BM.localdomain (unknown [218.76.62.144])
	by mail (Coremail) with SMTP id AQAAf8DwFXWBAC1rObINAQ--.65283S3;
	Thu, 24 Dec 2026 19:22:41 +0800 (CST)
From: Zhu Ling <zhuling2709@phytium.com.cn>
To: maz@kernel.org
Cc: Zhu Ling <zhuling2709@phytium.com.cn>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/1] irqchip/gic-v3: Preserve SPI state across hibernation
Date: Thu, 24 Dec 2026 19:22:33 +0800
Message-ID: <20261224112233.10625-1-zhuling2709@phytium.com.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261024144720.113165-1-zhuling2709@phytium.com.cn>
References: <20261024144720.113165-1-zhuling2709@phytium.com.cn>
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
X-CM-TRANSID:AQAAf8DwFXWBAC1rObINAQ--.65283S3
X-CM-SenderInfo: x2kxzxlqjsliuz6sx5pwlxzhxfrphubq/1tbiAQASAWsqz80D+wABso
Authentication-Results: hzbj-icmmx-6; spf=neutral smtp.mail=zhuling270
	9@phytium.com.cn;
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU8nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

Hi Marc,

I wanted to follow up on the v2 hibernation patch. So far I've only
observed this failure on chained SPI 189 on the Phytium E2000Q.

Could PPIs, SGIs or LPIs run into a similar problem after restoring a
hibernation image? If they can, would you prefer this series to cover
them as well, or should any fixes for those go in separately?

Thanks,
Zhu Ling

