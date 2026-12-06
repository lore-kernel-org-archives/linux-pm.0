Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796581809;
	b=y/LtTSpznJeJv4CscSNdndh3FYgHNQEg6E3BGs7LytUcgQkjzkcHSkegKagk5W6lwagm
	 Hv1rg3tS2M+R+vQ0TtcggSPr+Vp9qiE1omJNwIPaHnHKA4powyJ7hZdfaYasuyx0KFw9K
	 +wtzmwi0GLiNLhC13uIcRRox2N9/eoxC30+fIogyzuwBsiCSKCIQVQoNz7ngE1luIsnF1
	 5Z3ui+mHS7S2WRSESZPNvtO68g2naiv7vKhai1NMD2vTLS+mTP/F4CC8MkyU+B9eHnNVU
	 TJ/5Yx0o85xxR0tX1ovSHDZdat65aTHHpzKUgJB507w8Cw9Q+LRrbYgubQFPOTTUk/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796581809;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=PszhTKx1R9SLKc0NtEbvvTaItj12MPb81/aixszQA4U=;
	b=WMuNLx5RCPEDvsHt1IqsBLwqtfCNNFRZ/I9IUUNnvfC2Uhe5F9i75sLl+QhHvecI5jjA
	 LyuMlRkBZNuHSdb0JERqu5odYQnDOexjBnLIudo63xDSoqxOTWbVGNu4sjGyIt8DY5z9Q
	 Adb0gT/NpSPCpHtoCoAieMhpAvtw0qrDEjsaB/jS0dURctTX9IF/vM1hx8SqgfR4DmA0+
	 vT5/c0/A2A0Zbl1jKUhlWGrMrUh+MfyT0PnkZ0bXwvmRC4kwHvk23p1PZfNboXwJIecdU
	 WI9kbH9NWHQzXfR9DElTXhJcNfLB1P7Bymn1+yUrH32D5PUcL95ZJKh3EZpt4PfMg3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oldschoolsolutions.biz;
	spf=pass smtp.mailfrom=oldschoolsolutions.biz;
	dkim=pass header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b="Xki/kFJl";
	arc=none smtp.remote-ip=217.72.192.73
Received: from mout.kundenserver.de (mout.kundenserver.de [217.72.192.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C507606A332
	for <linux-pm@vger.kernel.org>; Sun,  6 Dec 2026 18:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C507606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oldschoolsolutions.biz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oldschoolsolutions.biz header.i=jens.glathe@oldschoolsolutions.biz header.a=rsa-sha256 header.s=s1-ionos header.b=Xki/kFJl
DKIM2-Signature:  i=1; m=1; t=1796581806;
 mf=PGplbnMuZ2xhdGhlQG9sZHNjaG9vbHNvbHV0aW9ucy5iaXo+;
 rt=PGxpbnV4LXBtQHZnZXIua2VybmVsLm9yZz4=;
 d=oldschoolsolutions.biz;
 s=s1-ionos:rsa-sha256:QJyJVYhru9I6//sLuqN7YmgMHO5G
   BmrNzXwWAiuxThvVTkUy/xZb80qAwOfpAw4tNkW4BnfwY4wNc2yahAhZfpM1Xqnb22uTyJlpbp1
   HM2zQ1Lr4/MCg/FCWBW6Z5DGLVhHKpodHMe05y6s40NCR7vsTMxdFR2q6v1KtsKx+HmU41HeXwA
   xA/Bsednbv51p82Vz6vgmBq/ffePehwvVV/ItfVKaLtF1HSM52sHVo2h8CT3WbzQBI/KFO+ohO3
   ifKbuqIs3xTR5xW/vTjCYw0qYdtpDRNaEe5mYgpYSQfHg6IGV79VQ8lnHjHkDCI8Z/38HSBM1rL
   a+DVgr/xltjXCA==;
Message-Instance:  m=1;
 h=sha256:
   2frw2SwrxtOwKxBGEs8poMxbLXyTONnT6bRJX8wPrMk=:
   PszhTKx1R9SLKc0NtEbvvTaItj12MPb81/aixszQA4U=,
  sha512:
   wGURmIPXoiE+AFYU56RH3cAT8ks5UC6KRa5mhCkEpV68AiBgRaMC5FxxjPVYCkXTcS39q7IEUaHCqgGl/hkm5g==:
   wX0nUHXszp1DnAQWi43h4DtwzsnurVw0cNvtLqmmGLcBVVu2kr5FEGxp+7kKJCeDby0Xs41muw8DdjiCzd/hKA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=oldschoolsolutions.biz; s=s1-ionos; t=1796581797; x=1797186597;
	i=jens.glathe@oldschoolsolutions.biz;
	bh=PszhTKx1R9SLKc0NtEbvvTaItj12MPb81/aixszQA4U=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=Xki/kFJlikMKy7Ns2k/At92IhrrvIqPtUpoJkFbvCu0PEp+1wCZ1uSF33bddSLMT
	 UOAbqjYOJVXZnUlo+IBhF4Ta8+HMBPaVmxIU7KZZDrGeKs2kTx3mcTG7PCx4VcoEC
	 DiH+kuv0Zrdv/hmFeAXJKiVeFxUtct2I3pvhqmoJQ2SQ+vtYoYMq3EyWIRb7+8Vpj
	 WgEZ8sYKQomDeEep8oT8rgMoIqoKl1zyq5BJABpOQYqHiXBncRvOKYrtdZRXLiAfu
	 KjBn8MZw+O/EE/l9xDz/e8uB1XamUcF7LKkkuExn7Jvplhq7kslwPO0i0pxPJbhkU
	 FjWDkorLw1yNwGSQNQ==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue107
 [212.227.15.183]) with ESMTPSA (Nemesis) id 1MKc0o-1xt2Kn0s60-00Xls0; Sun, 06
 Dec 2026 19:29:57 +0100
Message-ID: <5c60c932-059a-422f-998d-641793424743@oldschoolsolutions.biz>
Date: Sun, 6 Dec 2026 19:29:55 +0100
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] interconnect: qcom: sc8280xp: Keep CN1 and PCI0 alive in
 the wake set
To: Xilin Wu <sophon@radxa.com>, Georgi Djakov <djakov@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org, dragon@radxa.com
References: <20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com>
Content-Language: en-US
From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
In-Reply-To: <20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:bJm3Ktm29Ck/px6nAf2HEVqcrJdjp9y2fe1Ohcfsnvobvarek3M
 W6BoxynuhW2Pjdv2ZugmepUtjiToFlx8hukO5V35eNFM25orIQMj22mnyxW5y3gEEDk7e94
 kC5yvZAN7G1cZD/er9FDHFf6HylZHGaSw8HrbzC4W4FOa1QmKemVWW0A0J8qlbE9mjiP3hz
 mL+HWLZ7B/19cFTBvRAyA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:F9Zd0eILQwQ=;5+V0VmIL82QeIEx7uj9tGfexQR1
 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

Hi,

On 05.12.26 16:39, Xilin Wu wrote:
> Mark both BCMs keepalive. They then get a minimal vote in the active and
> wake sets but none in the sleep set, so the NoCs are clocked again when
> the firmware runs on wakeup, without keeping the SoC out of CX collapse.
>
> Fixes: f29dabda7917 ("interconnect: qcom: Add SC8280XP interconnect prov=
ider")
> Fixes: 2cc0e7454c78 ("PCI: qcom: Add D3cold support")
> Signed-off-by: Xilin Wu <sophon@radxa.com>

I tested this patch in my X13s sleep experiments and it has proven=20
essential. Thank you for posting it.

Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

with best regards

Jens

