Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833866;
	b=fbMvY7WbNbb3mxw2tI3K+lGIQRFojgqSva3Og9aTNWrdZ05Z5Nf3WSLBxdtm3TASw11u
	 8XR3TcIF7TEQwOI06o/s/szvLYtAT3LvsdLexhbdOe7Cyx04CiCyKZFGldX4yQLNRLTpp
	 48CeRoOfQnSaP+h/CNHvJUqEl9Y9C35MSL77c6BjlHxvhav3nRJUQm4/lQBSVcsVh13Jl
	 2HQyd4G1En3WwDFFpnwU+FwMMS0j8QSNJwzLEY9q6P9XbtN55RH5Xufa02GOcXTjUmAEt
	 lxZ6cJf7cmCqDNRbkMbRa6Cs+T9f/koSRP46Q2184gUHsc0KbbAOckHFfGz4YJ11Zug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833866;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cdP2YTXXEmyp1QuNvIe0G+XaEsMMVd82Gjdybbe4cGQ=;
	b=VIqFHyMTdvbwCJ/7JDQvRkjmkOf0I1JJ5blJwoSfFNzhdfhhTPVox5etdS8mIfBkWDQR
	 rzEOszgD4/0e80C8qRy+jzg0GrREni9VJiUbMDAiVLuOTlIm4lJwcYQsSfXiCm+SZRBAP
	 Fo72OD8LKlZYRjxO9ghlpfXXjt2ETULrSn/0VOWl3cTnoxI8KljiWuMJkpM580gfziRGm
	 kKRymTm+8vcUA/eNWZJ19cZ9e0UdWthPKplPqh5ClvFIQoACevy2Ojm5XxNv1n6cIBFEq
	 HzxHXGfHDrnbhQqobT+h2532orpkSOGYKJa32MAzPR6zUi/m9u+YkKmaHIFamUYqJ+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ef1Mbibb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 54009606A31D;
	Wed,  9 Dec 2026 16:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ef1Mbibb
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 16A7E1F00936;
	Wed,  9 Dec 2026 16:31:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796833866;
	bh=cdP2YTXXEmyp1QuNvIe0G+XaEsMMVd82Gjdybbe4cGQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ef1MbibbaZLNWaGvbL1BwyR7LWjiy/91eYrJW8GuyvuGZlBOdrb06/V0l60miefY2
	 nfukZktVm3hZI7xhuRI77e4B++ZRh94SrdGc1c+0vOADavoPRJA3cOjmI3Bwz0d1HB
	 iqS4RVsIsg3U7bdFSTC5DRHBIGiPRetKIMPO7b2mmUCJCydum12dvSkI54KevUDEk5
	 Cbfjqji+G7IFGndQghzhVIlRCRvWpEWXtWTXjOve7cgUizTET1uHf9ltyFrInas3ys
	 ltOoc063oQ/p9EKv7DJeDpY7GoV05m5BVn2/nF/WpobVmoz7ufOLwcNbvTWXGnJU6e
	 H23h8ZO/L4aaw==
Date: Wed, 9 Dec 2026 17:31:02 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Wei Deng <wei.deng@oss.qualcomm.com>
Cc: Marcel Holtmann <marcel@holtmann.org>, 
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	linux-arm-msm@vger.kernel.org, linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pci@vger.kernel.org, linux-pm@vger.kernel.org, quic_chezhou@quicinc.com, 
	cheng.jiang@oss.qualcomm.com, shuai.zhang@oss.qualcomm.com, jinwang.li@oss.qualcomm.com, 
	xiuzhuo.shang@oss.qualcomm.com, mengshi.wu@oss.qualcomm.com, 
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, Rahul Samana <rahul.samana@oss.qualcomm.com>, 
	Yepuri Siddu <yepuri.siddu@oss.qualcomm.com>, Vivek Sahu <vivek.sahu@oss.qualcomm.com>
Subject: Re: [PATCH 0/3] Bluetooth: qca: Add QCC2072 support over the M.2
 auxiliary driver
Message-ID: <trkehvcb3j6cjtkevr3b5ofscft5473i5m4mjavdot2kgln5pv@levjlu3ywxwy>
References: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>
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
In-Reply-To: <20261202-b4-qcc2072-aux-v1-0-9e43386e5417@oss.qualcomm.com>

On Wed, Dec 02, 2026 at 11:44:02AM +0530, Wei Deng wrote:
> The QCC2072 combo module is attached over PCIe and exposes Bluetooth over
> UART. Like the other M.2 modules handled by the power sequencing driver, it
> is not described in firmware and is discovered at runtime over PCIe.
> 
> This series adds QCC2072 on top of Manivannan's rework that instantiates
> the M.2 Bluetooth interface as an auxiliary device, instead of creating a
> devicetree node at runtime [1]. Since no devicetree node is involved any
> more, there is no qcom,qcc2072-bt binding or compatible. Patch 2 uses a
> plain auxiliary device name as the PCI ID driver data, and patch 3 matches
> it in the hci_qca auxiliary driver.
> 

Sashiko failed to apply this. Does the series have any dependencies?

Bart
