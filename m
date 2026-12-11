Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988710;
	b=N0U0i2Gsvj8zNQu1/m/ON9PiGu5B2tTuPN7Qy4ANrdQlxKpJ58WWzKwDu+BUOfkPLnCs
	 KgfO4bUCH/TUZYYg8/sKvWxQFJ76J5GzpVwoAMhYb1QwhCbYCg7l0nlCf5ecjZcwnINtm
	 KhNoVMBHbdjCBpxcLUu6nt+1FX+7ZYZvi3MrtvrRJDZ8hIz2Rvx5TH0ntxdx050lrbP9L
	 SN8jQ8jorMj1rVkN98H0k0IL8KATZ8Uk37RaRiVu7Eywk7wWJ6875p1gjw1h5S6GtGco7
	 HsLg4Lrj8UxQBvXgFpJ+77fbYi161vXY+w6pNdHsTg/jNbRlhCV2PfFW6ONTYmy3eFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=N2uWPIqg3Vgi0dKQoU0XyIsCcdwl2CetWnm2NsYEVIk=;
	b=Fk8Syfumw7H81eymoOHn8OAdQcXnI5mIrM50OpsgHX3URH/Gv5Nc4PboVU+i7Rma/a1p
	 o0sFNu0dgFSCy/c8q0LWcvK7wV2LRNEI5dEenR3n+/HDouUi06fF5fGpY8jdSbTl9kYSd
	 B+qktzm29a+NWL84nqY4COUoeg6nFpqL/A745RVGyJhn4T9vL7JMxY6FZ5ZMWNtnbixox
	 y2PsuxV6+B0U5vvz7sFn0dyubbD1cf4Kmb0+vdNqPyoirNOEMPOqkZRRs98FdIGEsrHrA
	 p6kFtQ3BNrbduWzJ6dhO6lquoI2jqlDTvAl+4jdyKu1zd4AZUQksXy03+ashKFKBM0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GjOImZuw;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 483F2606A31D
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 11:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 483F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GjOImZuw
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso438804a91.1
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 03:31:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796988709; x=1797593509; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N2uWPIqg3Vgi0dKQoU0XyIsCcdwl2CetWnm2NsYEVIk=;
        b=GjOImZuwVHh2ZA1r7h2Kt9NEtweMg7x7a4MPqAD1N2vXHOifXBnHTpyOZeMMRoiolZ
         NBHnibkJ941Jh2eDQpv6AYmQuaQvlkMQnBd16Oupt3mF9Ae7D2TqqQnrLWteCNBYO7Dz
         AG1y3QT/TxVQ6TJCOUqf93RTZkG/zng5sBQcmF1fmlemGMUj0eCj6tkNnftUr33EbHqG
         xGkUKtZIDa9S5sOAja0HVUgknvjAl194BLTzDnT8qHKyv0fXoTV7ypexGj6+oPfExkPd
         m0LBdQNSCXZAWpkcx2jgFfYqwVwIQZND3VCtt2KqaYSlRFagsrR4ZSYG/QdaJiGXqvnF
         xf5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988709; x=1797593509;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2uWPIqg3Vgi0dKQoU0XyIsCcdwl2CetWnm2NsYEVIk=;
        b=IDxJMwwRN7Ovwa2fARzNpe4wFGbI/Kva+MMXtALc3PT8ekpt3DnD4yGez2zDn9NMJ+
         VEkKyYuzeYr0pHcs8nwL7M/1mipgK01kDnRz8JXm/zyPKh8LzR/2Q21x74lv7IqRDltm
         EQA8ncJ+2PAHJB1ZUQvy1sHCmVl8l5az+AaPQZomdRLPUN3hGJkj0bEYLGStaPn/j7Wh
         aVvDRNjXvNft+HkZqYoz1mZcJQhOtUbs8zelDd2nECAAg3dPjxytFUBVX+i/ZRS2tCqC
         HuABibHmbK0VudCvYbZBfOdNgd+4xxfxmPQDKjDam30/LRXhnS4DRfFExvJrmKfJhN/1
         z8lA==
X-Forwarded-Encrypted: i=1; AL+hErFI1lNisAisvxutFy6uUxJ76z2bpD6Xk+Wd//Qavbwykf9VByo/lgnKuiBwLgCJe1+aVABj3X/UWg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEm1CDZkIdW1UVhDDy2sWEYI9nD0f59/Fdt1QwDIrIh9fo8+z3Z
	yvtnpQyjQuNTgGzoYq52vOd7lcvp9Qh7nmlE9sqbhg7Co6XRl1otloVM
X-Gm-Gg: AZFdTZcBYXGQ5Tvb2mGemlf8OijX+4dGbXxrOSzbw5i3bLW7ZXmkJNaY9TY7/0AFpSk
	xsRg+E4qNQWZbg8GjyoaMfhG4Xef5QQlgkErUSkI48YmCUvBkL3NxSpTmaafOK3oDyV37lO2bPA
	ZfTwdRhFaHfw3lS5zrRftHC3dZBvll8vaxd0+uFQF4MWecbbNg7/De3gm2a0TVtrfSZJcUiFb+e
	zSjdrkV3qe9wUkDLY3PYnC29DDaweGnO8f6XntqhKTn8AzHQ1n+7Rp+FO10fMrTnhxPf9NEtfF1
	RWDtsPqPC7HY9OmRlrfVmBfasQG8ole079X4529/TFLsneU8Ze/8cFzhtvmX7k+HJkj6dFysnRT
	LwJSAidaDzVpSiCSHBFJHqnfU9MTq0k43rOW6bwW4tQST7wkoBjSVSj/j48Ujb113OcspR+p83D
	jfExQ6CLKcfFy0TV+ZZhKllRZKpB60Pwm4db1Xhxi7Hro9lvv/tzVE9qcOcncHz7WJDfd1o1lNE
	eXHSiBGugXuDjuh9nPDb3aNqi+cRAuYtvf5jgmOLQURJdnxl7jREy3fy/WIk+0R/q3aI4S7qjm8
	zWkzRfjWwbQESPUgS/i8d++ys/Zo1r6UpgGJLPe7drw+8G+MTcU3qZc2CRFjKPB6Bdi/bAIhuUP
	6xW5PIH4U+68qnPW6Ixi3iB/Q6jry7kl5/dQ=
X-Received: by 2002:a17:90b:5650:b0:3b4:1997:3495 with SMTP id 98e67ed59e1d1-3b8ba85dc15mr2163539a91.57.1796988709537;
        Fri, 11 Dec 2026 03:31:49 -0800 (PST)
Received: from [192.168.0.254] (KD059138194111.ppp-bb.dion.ne.jp. [59.138.194.111])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf507f8esm3250972a91.14.2026.12.11.03.31.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:31:49 -0800 (PST)
From: Lee Youngjoon <getfeus@gmail.com>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: ulfh@kernel.org, rafael@kernel.org, daniel.lezcano@kernel.org,
 christian.loehle@arm.com, krzk@kernel.org, linux-pm@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v3] cpuidle: psci: Skip Gaokun3 cluster power-down in s2idle
In-Reply-To:
 <CAPx+jO9eaUsyKuohm=zj_R1cZvPE7g3qXQJKtK8ePtz2i06BXw@mail.gmail.com>
References:
 <CA+m4KrBkbTK9CrQXQ5Oci0LoSJ+LisLhnRh8qj5dh=zDkOUSLw@mail.gmail.com>
 <CAPx+jO-14ZagX-mjrR26nnxmVT33gk1z_Pq_e8n_QofNWrmPag@mail.gmail.com>
 <179696968787.51584.15403150573113214875@gmail.com>
 <CAPx+jO9eaUsyKuohm=zj_R1cZvPE7g3qXQJKtK8ePtz2i06BXw@mail.gmail.com>
Date: Fri, 11 Dec 2026 20:31:46 +0900
Message-ID: <179698870685.41676.17741813469007733657@gmail.com>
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

Hi Ulf,

I don't know yet whether this is a regression. On November 17, before
applying the workaround, my GK-W7X woke on a power-button press after
GNOME put it into s2idle. That was a local 7.3.4-based build with the
msm DRM driver blacklisted. Its DT described the 0x4100c344 cluster
state, but I did not trace which state was selected for that suspend.

On November 27 I reproduced the reboot with the cluster state enabled
on a diagnostic build also based on 7.3.4. The earlier wake gives me a
configuration to compare against, but I don't have a known-good
upstream release for this test or a first bad release.

I agree this needs more debugging. The first thing to check is whether
the earlier configuration actually selects the cluster state under the
same power-button test.

Best regards,
Lee Youngjoon
