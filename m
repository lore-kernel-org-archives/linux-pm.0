Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201298;
	b=Y3X8ph+6RuoWe+70MDJgPEIbYo6vrUVlSX1lvLPcCRTvVJDoBrSecscDs4a7x9oxVyqk
	 Robs3PPP2XFXvKYoITlgbe14HTKsyxtajfHU1pUD15a+3nYT+OwVqIFvt3CINvy+F9Sob
	 Ps5SXfN989lovbNcy6CVRu4vnnbTr5CQcPtUjL089twUAGC0eGLcbqEohmfY54SAsUTPu
	 3bb3pXoAw//whKuXY8g2EdauRHiad6aDJSFgqf8CT/kGbfzsdXLrBB+ZHWkozld9Tk4Wn
	 t3M3daiLaSb6bmfOEY8R9rsdhysR4+1G9pXTcmLoDtMe1n2RQa8Vk13Nef79GHNUDZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201298;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/zn3JmbOs5PPfbtGaeHxShi3xpeE8D7H/wGa2V3NTCo=;
	b=YHEd0nUYILQzgRCC4AqxSQR2m9KEaPJqvVAUM8T7iwhalukV8adjN7j+hPOJ2IGToNpi
	 Ofw+Nq9KNewPutLqgp3/3NQgS42kCOR+zjDqpwlWa1a3OrvmkW4beRRN0PCLBaI/Sm6Yc
	 OPZQZ10uhe22/5qWH5V3bbEdJIObvCK9FY7+mBclQg1fOskiUuoK54q5bg+7JfFeM6DiO
	 MKmwe2AqjM19D1BEgaZFi9optd4VnAFLGJP/YUECToGMbxHwIVGCNIDuOyNPBPS2nNEOk
	 U3k/1oCDKDjeyEf9E2vOiNmhQSgkl2dvtX7NOZAWpsD5btkAC3nveTv6wybOFUsU+ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHQd6R+0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD7C606A327;
	Wed,  2 Dec 2026 08:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHQd6R+0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D5BF1F0089A;
	Wed,  2 Dec 2026 08:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796201297;
	bh=/zn3JmbOs5PPfbtGaeHxShi3xpeE8D7H/wGa2V3NTCo=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=PHQd6R+0mI8WCWUBy3kWpHkDwFABPgk0UX52cZZObAL6c0OEqMNgNwzz96+0X1Xe0
	 f/IVl58BkjkiR8r87rIfYDYs8sdSp8WdSvWVdTfcFZR4C78vLqN7ZXzO7rm97P7oM5
	 g5w2hO0l/5kkPxSpQsjzL5R22Z5qoqr0AyXm6ImxTGuT3U01wNl5Qa3FPeBCjjKU1L
	 5YxWPxZJby+RxKJNpcOpJzTiTXFD2SCcOYLx4S54c9I58KN7+oQVdBdMcbVjcgKY8M
	 234sq1Cxw1HqeP3G20OjMRF8uLENTHFh/+TN4WLvKIyoYFJd8JaYOfI9/Eg+MTyPpf
	 tdjWLZP7/Q8rw==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 0/2] bus: mhi: Address MHI system suspend abort
From: Manivannan Sadhasivam <mani@kernel.org>
To: Len Brown <lenb@kernel.org>
Cc: rafael@kernel.org, Manivannan Sadhasivam <mani@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, linux-pm@vger.kernel.org, 
 mhi@lists.linux.dev, linux-kernel@vger.kernel.org
In-Reply-To: <20261113151940.2922539-1-lenb@kernel.org>
References: <20261113151940.2922539-1-lenb@kernel.org>
Date: Wed, 02 Dec 2026 14:18:06 +0530
Message-Id: <179620128608.121678.4574307182307261715.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=768;
 i=manivannan.sadhasivam@oss.qualcomm.com; h=from:subject:message-id;
 bh=n+aj6YjC0OUGlbG6JLSeyxuJc41LWzs2vxBJbbjF4Rk=;
 b=owEBbQGS/pANAwAKAVWfEeb+kc71AcsmYgBrD9tJSf+lYnO4si+qjdJjqwHsmhjsEjeswRnDU
 FfZk5pGkT+JATMEAAEKAB0WIQRnpUMqgUjL2KRYJ5dVnxHm/pHO9QUCaw/bSQAKCRBVnxHm/pHO
 9SK7B/9GwvuIAOwZQBBpFcGRWkr1Dzjpwt1EKYCrFJJ+PPvbjFyIOlkXmmyj/H3eKzV0sPzRp07
 W8dVFk0OgQDRd0CZgGeMtcyIFJmgmUMwIepF5rALBQRfhPIkwAp0kRx6yDJhK/6XCeBd4bRxpj9
 +FYEYR0qLmmkaY2RqrfMaLTWzuuIoPraPmXzBOPGIfv/d4KqhCq8+1OeBSd8s9mVJUUyPoXF+0A
 HTyrDwTN1hJ5HZnwuaPdfjwi70yn/6mWG2A/1z72a+C9vJeuarMq4E1E+i/SSPfyZp8T3EgVtfo
 iyIyqg+QVwfkFzrHn/k9au5gnlqjrZjvSv8sZj8veHb7Xhcf
X-Developer-Key: i=manivannan.sadhasivam@oss.qualcomm.com; a=openpgp;
 fpr=C668AEC3C3188E4C611465E7488550E901166008

On 2026-11-13 12:17 -0300, Len Brown wrote:
> For Upstream:
> 
> [PATCH 1/2] bus: mhi: pci_generic: Prevent MHI from aborting system suspend
> 
> For Debug of underlying MHI issue:
> 
> [RFC 2/2] bus: mhi: host: Add diagnostic print for -EBUSY in mhi_pm_suspend()
> 

Sorry for the delay. I just sent a series [1] that fixes the suspend abort
properly. The problem with this patch is that it will allow suspend to happen,
but the device will be broken post resume.

Len, please test the series I submitted on your device and let me know if it
helps or not. I validated it on Glymur CRD which showed similar issue and the
series fixed the issue.

- Mani

[1] https://lore.kernel.org/mhi/20261202-mhi-suspend-fix-v1-0-451bdce5733c@oss.qualcomm.com/

