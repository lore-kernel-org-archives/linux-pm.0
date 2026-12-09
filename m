Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829690;
	b=KAebtknoNnK3w1Q6D/v6m+7tnp5XwLljnuET1f88+N8gjpl7dyYdN+pUg1sq/pJfwSOE
	 SbwDa8BmrOkyiB/mUcvu5fxudJJnzu2B//9vo+hpzGlhkRFlX9iR4WLDS7qzBhwZXNf/6
	 Wbe0DcWVWJk70ek4kMZ3gRW3tQjexWNmsop0PcFo8IwU9chWqrcMwkxyJCW9FUaHikJZS
	 pun7TroeZpXocKUUqtWkBybGc+ARCj3WotM/GPOkAVPNi7vltRl7BNUlPBwXnBz0rj7ho
	 vTZ0IJnNrsqarUsSWzl17tSmWb4wBmQ6oYFP4QIKqe13GCP5Cfx5bAjMpT64781xPZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829690;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=8OAVyKWO8WqC5Fo9E4c6okGn1D41ZwRSix5nOX3w1YE=;
	b=t6O2f/jnjHPZEGNc3na6BB3rgMZYKjk6lF87E26HpB90lcHNW5doWuVy/UYB49uQ6lco
	 BJLYm1fYWJlxa45/RRMqtGWO042EL6e3QxD/VHRoUEINRE0s4MGTG+5M0zJmTsGiNY7yx
	 OHfTwm7UKq38BwW9X6SLMKFIsDzdgPnISpVb8KLaeTt1xKUKHPC2FGOHkopaSz7ZNRPLj
	 54dxvtqytwXhRUHOghhySjULRYOGtwS5ZtZbZAE7xMDMXz/EXhYArqnujGdG6SGb7c+XR
	 6urT3O4T9GfZZCUmN23bMlLcMdCCvc16LW9wTlsV8ITVQQn+3hpNwN9YrZliCCQmCGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ciosgHYa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F1EE606A31D;
	Wed,  9 Dec 2026 15:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ciosgHYa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB7861F00A1A;
	Wed,  9 Dec 2026 15:21:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829689;
	bh=8OAVyKWO8WqC5Fo9E4c6okGn1D41ZwRSix5nOX3w1YE=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=ciosgHYai1306sZGEaOpPSOO7vEHJMTZi2za1vkB+AhjnofH1NeSobLGVsvR72zyN
	 icSnmw+VHNQ2awPkBdfUUQjp+kpOuOdaZZ6c2tIklNN3Z/7YDvB+suCSrT2yIF1Fh/
	 ZikRAPTKkLjcIT/CPi94qK7jJXjfXFA/sTdk4QYn2yqU7rkK7hB96/ianA3T4+stUM
	 7fqWSJKM5E8dsDyNfEuMwasRpbXW9wxcbIJpG/fmnguRtoOIFbfZ1rEhMnxCHzUcz0
	 OWgs19qpKfy1DJR2UCHBCeXQTGcfyTk7JJW+8mCCHpKugovOY0n5nT3Gvgj3KloO2s
	 ZvdVQ8w6AETsw==
From: Manivannan Sadhasivam <mani@kernel.org>
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Lorenzo Pieralisi <lpieralisi@kernel.org>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, Birk Skyum <birk.skyum@pm.me>
Cc: Rob Herring <robh@kernel.org>, Jingoo Han <jingoohan1@gmail.com>, 
 linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <179181074907.22199.10556821368232442334@pm.me>
References: <179181074907.22199.10556821368232442334@pm.me>
Subject: Re: [PATCH v2] PCI: qcom: Power the controller down when
 hibernating
Message-Id: <179682968636.651080.18341563160762614720.b4-ty@b4>
Date: Wed, 09 Dec 2026 20:51:26 +0530
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0


On Mon, 12 Oct 2026 13:12:31 +0000, Birk Skyum wrote:
> qcom_pcie_suspend_noirq() leaves the controller powered when a device
> below it cannot go to D3cold, and qcom_pcie_resume_noirq() then carries
> on with the controller as it was.
> 
> That is fine for suspend. The same two functions also run as
> freeze_noirq and restore_noirq for hibernation. Devices are normally
> still in D0 at freeze, so a controller with a device behind it is left
> powered and the image records it as running. That image is resumed
> after a power cycle, by a kernel that may never have brought the
> controller up.
> 
> [...]

Applied, thanks!

[1/1] PCI: qcom: Power the controller down when hibernating
      (no commit info)

Best regards,
-- 
மணிவண்ணன் சதாசிவம்


