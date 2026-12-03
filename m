Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268015;
	b=Nh7tvvW3GOegK0t0NBofe0rBuBuOIFd69JlxOFMDvAGBY0yMmZRd2l3c/zaVKiL8H+cl
	 Nr5d/6ANbhr1uesq70uKP2DQ+otL7fYd8HMta2yEc8tGQQ+ZQk2AasYUIAxs/A/EGIcmJ
	 qLYql+RqRGmDd0+ivbJ/tUZpglIR+Qxi3I2vsZOe016Fi0vZh8PZv9cpn+p0LWNbcO5vj
	 1S0BTLy2lpt93eHVVzRZh/Xu/ZdRPO/YRUsII+lAmBIAQJ7j5oVCxMe8cTCicvTpLCFl2
	 n8r4jFfEDzZ+X2s6s7YUPz+p6BnYvFBRv1SevE4GyvIMaLfOhcKo/XQSMlOQArnjYFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268015;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-Originating-IP:X-CM-SenderInfo;
	bh=pqLVmpgGNbXfFGTUf/CetKh1KGK8Ted3V2V7CPRH42w=;
	b=G24lNKEKyNslmjSawRrTODsOCcKIqwUGxabIFDREJWDaj3/yLp66N2TKKwXkYye0txHj
	 sZkCOvCznCWcVZVFxdYL4TeT5PnvNZaUsmCELJQzIMEKT4l8H075UBRPojZvYLPeJ/PTR
	 AfxnEqiMTIzljcX3YuW61BI8r3F8ruepS50nQBh12uMY/J05MtD0DHAWDaVgBHjwRFeZP
	 8Ki0X0R1HOZMyPTPuCFMzI+9MCWyYHgyaHr6pf1QHqGUUzd3eYAW3Kn+8zPypt5FfemXb
	 JRpuc9qHYcYdDSH9FY+KS3BQdkshy2GLKVem7r7+Vief7hIAmwvEUpO4ez8UcbiPDkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F501606A322;
	Thu,  3 Dec 2026 03:20:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F501606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from localhost.localdomain (unknown [111.196.243.141])
	by APP-03 (Coremail) with SMTP id rQCowADH0pPn3xBrBGtFAg--.1509S2;
	Thu, 03 Dec 2026 11:20:07 +0800 (CST)
From: Pengpeng Hou <pengpeng@iscas.ac.cn>
To: Wolfram Sang <wsa+renesas@sang-engineering.com>
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Ulf Hansson <ulf.hansson@linaro.org>,
	linux-renesas-soc@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pmdomain: renesas: rmobile-sysc: propagate power-off timeout
Date: Thu,  3 Dec 2026 11:20:05 +0800
Message-ID: <20261203032005.51319-1-pengpeng@iscas.ac.cn>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <ajqWZjI3RNzSTZkV@shikoro>
References: <20260623135439.44970-1-pengpeng@iscas.ac.cn> <ajqWZjI3RNzSTZkV@shikoro>
Content-Type: text/plain; charset="utf-8"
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
X-CM-TRANSID:rQCowADH0pPn3xBrBGtFAg--.1509S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYI7AC8VAFwI0_Gr0_Xr1l1xkIjI8I6I8E
	6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM28Cjx
	kF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI8I
	cVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z2
	80aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAK
	zVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUAVWUtwAv7VC2z280aVAFwI0_Gr0_Cr1lOx
	8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8vx2IErcIF
	xwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262kKe7AKxVWUAVWUtwCFx2IqxVCFs4IE7x
	kEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E
	67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUCVW8Jw
	CI42IY6xIIjxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWU
	CwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCT
	nIWIevJa73UjIFyTuYvjfU5JPEDUUUU
X-CM-SenderInfo: pshqw1xhqjqxpvfd2hldfou0/

Hi Wolfram,

Returning the poll error alone is not sufficient. The SPDCR write
has already issued the power-down request; a timeout doesn't cancel
it or prove that the domain will remain powered. The proposed change
could therefore leave genpd and the hardware with different views of
the domain.

I won't resend that change as-is. The SWUCR power-up poll also tests a
different bit condition from the SPDCR power-down poll. I'd want the
controller's completion semantics confirmed before changing either
predicate or claiming that the two operations are symmetric.

Thanks,
Pengpeng

