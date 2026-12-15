Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325991;
	b=zNi5F3076eBibyHYyylFn+N25dfTdzHv2MMneDSEgbCnYhUSEWGCXciu2QEMqcFeXUMP
	 4iDtp8saOHtJpMNLtT2tpdaYfFt0DGMBZDzSRLImIc8GKgwB+3U3BnK/7O0/qiQRM5HkM
	 bCHws5+2xMr4P/amAsb7x9ZwjXL8gkfW0fKD1Q3pCYBEh+08naPtVE7tuUiPnFXyzFFZu
	 Aiq2SE4iRWpOWIh+RNyB47/J+emsz7hqlMUqSFc4IYKoek7BtLWFPtdUt5hmdBTfSHkvP
	 ACFmHFFISLKd1CfIG7ETDSTj0r6s/PNAw1IvOrblnaeNKiOqEeDMim43HLRjCgMafcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325991;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=9MoJL+YWgGIppvUjk34mf54idewTy4WFMnoujrkZfTs=;
	b=OdIcO0RMIxCUi4Rr/n2B9OO8TOH9lOFIIig8dpV2oXHuBIq9QMIx0nN1pKqsG1Jvcl8P
	 nXlnZPoP4f9Nitn4pPBGFeOTTBYjdXXloOPVDxslFkD3KZTPP/QtC5vVFeX55zrhfJ1RM
	 Y0E3++bXt6DSi4xRsAU4+0ljY9YEbSWg2yTbwyVF/OQMx3fK9lyiJpMh1jeDzvH80vj7h
	 Jn/X8xM85cS+72waRKQYH/auOCBKH0yya0zmApWS6v1eDs+AwrDfCIRw94x93KurJRmnV
	 SArrEUpzErZsFplXndYYCLp5rH+xTka6DRCPYMy6ArX8YGtpDSUwLd6yJoVjM6JxH+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYzh1jlE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65167606A31D;
	Tue, 15 Dec 2026 09:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JYzh1jlE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73B911F00936;
	Tue, 15 Dec 2026 09:13:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325991;
	bh=9MoJL+YWgGIppvUjk34mf54idewTy4WFMnoujrkZfTs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JYzh1jlE3wJ7XHLgb98scVX7vuBrPg+vAyW+/v5gZjRdm+GANzPoGyBNzz/Bmbx0l
	 xQ8Zw60MJhSAv5ff0vfws/OKrTXQK8tzxPU9oTM8h/kwf3Ku5gDN5/GkhRD6B1GWWp
	 jNb68m4Gk0rOea4OXxFPL/eUyqn69KGx7t7COBIyigbSrODlbXLxT3mFW59rDeqIxk
	 IoY3cDcOs9GMZhcnk/zdtIb7JWJorko5mwm0CJBCHiTS7UX5cJGCO5WAgO15IABWSh
	 NtV1vf3Ko3kyCLDqZMaAJIE2jrFKLOimk/VXA3NDkzTnYzNvCFPDBZ4eun5ev/6A+Y
	 HTIoEHNBbXp2w==
Date: Tue, 15 Dec 2026 14:43:01 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Song Xue <song.xue_1@nxp.com>, Alex Zhou <alex.zhou@nxp.com>, 
	Amitkumar Karwar <amitkumar.karwar@nxp.com>, Neeraj Kale <neeraj.sanjaykale@nxp.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org, linux-bluetooth@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, 
	Wei Deng <wei.deng@oss.qualcomm.com>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Rahul Samana <rahul.samana@oss.qualcomm.com>, Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/5] Bluetooth: hci_qca: Add auxiliary driver for PCIe
 M.2 modules
Message-ID: <ayEEC7xKoNxLPRdv@debian>
References: <20261130-pci-m2-bt-rework-v2-0-922fcad88987@oss.qualcomm.com>
 <20261130-pci-m2-bt-rework-v2-1-922fcad88987@oss.qualcomm.com>
 <CABBYNZ+FRuQ8Yw7ZNFZ17nra6h8XNne+xLsmKqkm=CUorqbe8w@mail.gmail.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CABBYNZ+FRuQ8Yw7ZNFZ17nra6h8XNne+xLsmKqkm=CUorqbe8w@mail.gmail.com>

On Fri, Dec 04, 2026 at 10:53:17AM -0500, Luiz Augusto von Dentz wrote:

[...]

> Netdev sashiko flagged quite a few problems with these changes:
> 
> https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130-pci-m2-bt-rework-v2-0-922fcad88987%40oss.qualcomm.com
> 
> Please watch over these reviews, I won't merge until it is all green
> with sashiko.
> 

I don't think we can make it all green with Sashiko. There will always be false
positives. I went through the reported issues and fixed 5 of them which seemed
legitimate. For v3, I will reply to Sashiko's findings for false positives.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
