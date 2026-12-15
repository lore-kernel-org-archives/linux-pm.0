Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325821;
	b=2WUgHwHEK5wLR0U6tp00QG7RQpPuOkB1UMzjTNUxPl7fKtI20WDPigP6ncl5hwgS853t
	 eHDEa585cuHGiUfv69c1Qe1YU/fQhytqR81/tcMR62+2MMTzOadCjholpHWT6ozeMvm2U
	 lA8C2/MYzG5HnykdWnYGsFrHxk9oTWyoKe3ewKSW1SVuFyIJUZnuIIDEK1wtrAFTegOml
	 JAyeHd9j00ITxRPXy99VFfee87F/J5rgdBvFA3z1NiVoscsuo25V31EvudbM8KQ6QgBQp
	 FcvKfTodoZlxld2L4letjvOQYdG9qBfoTYtup+3WS3smdTlQIdXjgOGzjeiKvXJnpqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325821;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Emdw9uyByE0gTbWeRnwtHLshA0WijlRvw++xVW8RWSE=;
	b=DlW1Old9Epj/rMwPO8v5JyPPIVbgrxUb6ByCRiLpD0AMxAcnELGkhoAkjnqhiCqqWMZA
	 JMDlhCAefmKhi8wMbm+soERqcppUSEMXoIyFTxuCV9dzxkQ5DqvmkEI8UAlU+UwV35nU4
	 UdDXNRh6iUYmNgrAa43uDY2auofRkb+aGSSdkHEwU+FWWVDMmCr9sXATmpTWG+MxaXE3c
	 cLCdeiejkB44nHDOhwQozzgBANJsjkSCvWBAvqMxZkQEFzf2byRHj3J07X1I2sKkaTZjZ
	 oZgsnq1i1hrXU/byXOgrBztoOb2w1ZzUGrdYhSNfaP6c9Xw+OmJjclbqXjTgiYhGG2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyvJBhig;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5686A606A31D;
	Tue, 15 Dec 2026 09:10:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyvJBhig
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 136261F00936;
	Tue, 15 Dec 2026 09:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797325821;
	bh=Emdw9uyByE0gTbWeRnwtHLshA0WijlRvw++xVW8RWSE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nyvJBhigTPKaL4lwSCUA/Z9bYzH4hY/5VavhUnc8zJyPr7PkpUG7gS5uSEMYdjK/z
	 Xdikcf3I4In943qEcmH5yNOJ/jDv27STt5NGNdVi0kkvJilddtHaAxjseNE/82gjEB
	 beo5Rtk6PNf74NiqQ7BPOVn4ZcdSBGGEgKP/sV6MoOvH1CkV8STaONEueD3gx4Pusi
	 iqI5Av0s3RmS5nsZk1Pc4faNtw5hQ2FmGAl9kFPNGelxOt0PcXzoWrjaoPdxixTHC8
	 UNYJEv1wtAo8q1WSTr1Y7yb0WyxbTmhhcUIfNDhv789H2k/eGdz2wkzQA+GiWsS1p6
	 +52Wy6BtxmnWQ==
Date: Tue, 15 Dec 2026 14:40:09 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Bartosz Golaszewski <brgl@kernel.org>, 
	Song Xue <song.xue_1@nxp.com>, Alex Zhou <alex.zhou@nxp.com>, 
	Amitkumar Karwar <amitkumar.karwar@nxp.com>, Neeraj Kale <neeraj.sanjaykale@nxp.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, linux-kernel@vger.kernel.org, linux-bluetooth@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, 
	Wei Deng <wei.deng@oss.qualcomm.com>, Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Rahul Samana <rahul.samana@oss.qualcomm.com>, Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/5] Bluetooth: hci_qca: Add auxiliary driver for PCIe
 M.2 modules
Message-ID: <ayD8DOvOHPxttY8v@debian>
References: <20261130-pci-m2-bt-rework-v2-0-922fcad88987@oss.qualcomm.com>
 <20261130-pci-m2-bt-rework-v2-1-922fcad88987@oss.qualcomm.com>
 <CAFEp6-2SAWPA769f-wtgsG9bYv+vr8DAVM4ohURmWmp6huqNPQ@mail.gmail.com>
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
In-Reply-To: <CAFEp6-2SAWPA769f-wtgsG9bYv+vr8DAVM4ohURmWmp6huqNPQ@mail.gmail.com>

On Mon, Nov 30, 2026 at 01:49:33PM +0100, Loic Poulain wrote:
> Hi Mani,
> 
> On Mon, Nov 30, 2026 at 1:20 PM Manivannan Sadhasivam via B4 Relay
> <devnull+manivannan.sadhasivam.oss.qualcomm.com@kernel.org> wrote:
> >
> > From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
> >
> > The QCA2066, WCN6855 and WCN7850 combo modules expose Bluetooth over
> > UART. Since these modules are attached over PCIe, these are not described
> > in firmware like devicetree. So these modules are discovered at runtime
> > over PCIe by the power sequencing driver, which allocates the UART serdev
> > and creates an auxiliary device carrying that transport and the power
> > sequencing target to power up the Bluetooth function.
> >
> > Add an auxiliary driver that binds to this device. It reuses the serdev
> > provided by the producer, brings up the controller through the existing
> > UART transport with hci_uart_register_device() and drives power through
> > the sequencer obtained with devm_pwrseq_get().
> 
> The mechanism being introduced does not look Qualcomm specific. Other
> Bluetooth vendors could ship M.2 devices exposing Bluetooth over UART
> and use the same discovery model. So perhaps the generic plumbing
> belongs in hci_uart.c or a dedicated hci_aux.c instead of each vendor
> driver implementing its own auxiliary probe?
> 

Maybe, but this series mostly reworks the existing OF based M.2 support in both
Qcom and NXP drivers. This can be made generic later if needed. Although, I'm
not sure how much we can make it generic since the HCI registration path is
vendor specific.

- Mani

-- 
மணிவண்ணன் சதாசிவம்
