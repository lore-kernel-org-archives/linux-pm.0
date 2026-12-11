Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959541;
	b=ZQqdnEsu/Rx7BARpAolbklduLAL2kPtypaaFVZRRRcL/qcFUicaYuiKMQZ11dMSyOPz/
	 44+/IBsx0A13udf8ggaSbj7S5GwG+PmjET9NpJY9AobS33LRrYbMnih9YCwjqigiDmS26
	 z1E95+b6FKZNpZa8yOx2mfrwX+AsOqPrClxWCVoeFb41Vw3AvD9aIZA9tR1cYynt/9biZ
	 v/GjpEHyGhXa/eEnesX7nrwgaHpUSk/90e/hg/kPR/vCQDs96CzLWx7u92Syh8l+yZIeZ
	 lcq1kheZLbrF7t8dVVxBbQ3UdmYu0X/8UbvGFS0hXHmLaJ7wQyLxY41Nm/AphTUxg5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959541;
	h=Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=6TXNDncILeN6MUcwVUKp8sdBWvl21lFYgSbu64bSnEw=;
	b=I09gO6WbnNLh7PpUWSzxPDfU/DCAyLIvVrtT0oLZvqJl/Od56GGypJZppTm28CeS3PZ1
	 cCLncBAn5cTxEXH3cAswc02EQBiKYP1z3ExiMjBUsO7sHEuaWIrPK0jTG4UxCCbTnA03B
	 W5YCgDmsOD4VEzD3j/6R8Q6cAV6d8YjcWz6/eL8KKZqDEMnyZHBLxWvn10rxOfpRRJMGw
	 8j3r1tJBvjQaipyTUDsBvHkpk/CwCOyh09IGpdLUyn5DJC6NwQ0yK3lktqypO+vu8Ajv9
	 KGmDBVvoAvi98031DRyyNdWoku8g0l2Y+xD5MbmNAqAaqT585SkIOLr37p+/q+SU5pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27EBB606A31A;
	Fri, 11 Dec 2026 03:25:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 762391F0093B;
	Fri, 11 Dec 2026 03:25:40 +0000 (UTC)
Date: Thu, 10 Dec 2026 21:25:39 -0600
From: Clark Williams <clark.williams@gmail.com>
To: Xilin Wu <sophon@radxa.com>
Cc: Georgi Djakov <djakov@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
	dragon@radxa.com
Subject: Re: [PATCH] interconnect: qcom: sc8280xp: Keep CN1 and PCI0 alive in
 the wake set
Message-ID: <axttMx_QMss3JfoW@demetrius>
References: <20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com>

On Sat, Dec 05, 2026 at 11:39:58PM +0800, Xilin Wu wrote:
> When the SoC leaves its deepest system low power state (CX collapse and
> AOSS sleep), the secure firmware (icbuarb_target_d4_exit()) restores the
> QoS and safety registers of the aggregate NoC, including those of the
> PCIe master ports, e.g. the XM_PCIE3_0 QoS generator at 0x1712000. If
> every PCIe controller is in D3cold, Linux holds no vote on the PCIe NoC
> (PCI0) and its configuration path (CN1), so these writes hit an
> unclocked NoC: a fatal NoC error, the secure watchdog expires and the
> board is reset by PS_HOLD during s2idle.
> 
> Mark both BCMs keepalive. They then get a minimal vote in the active and
> wake sets but none in the sleep set, so the NoCs are clocked again when
> the firmware runs on wakeup, without keeping the SoC out of CX collapse.
> 
> Fixes: f29dabda7917 ("interconnect: qcom: Add SC8280XP interconnect provider")
> Fixes: 2cc0e7454c78 ("PCI: qcom: Add D3cold support")
> Signed-off-by: Xilin Wu <sophon@radxa.com>
> ---
>  drivers/interconnect/qcom/sc8280xp.c | 2 ++
>  1 file changed, 2 insertions(+)

Reproduced on latest Fedora 45 7.3 kernel on x13s. Applying this patch
fixed the resume issue.

Tested-by: Clark Williams <clrkwllms@kernel.org> # sc8280xp-lenovo-thinkpad-x13s

Thanks for the patch,

Clark Williams
-- 
The United States Coast Guard
Ruining Natural Selection since 1790
