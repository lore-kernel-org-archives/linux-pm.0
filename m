Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440381;
	b=FWS1bt3ybRo53zNMeDlq4JiTNdJQy1rFQjrsbqLEirL4e7dttF9utVFBVS9t17COS4ls
	 8b1m2AvdAcsG1rM+tfB871EsCfFA9/Vs0xsQ57qhdtJC/qkgR/N2GpDCLTwPWhqQwqfbJ
	 pNJ5Xk/no66em8UMMbPEdFUCltPbPdbu4wv/UkKwwUM+BPdSkUNRXMMEoU2+HhXk7d2fU
	 QnFMIdhU05Ydun0lO3vk8tYrYKcSB01d2VHI/GcCd2p4VErJ+6/MLOU/TijWqDOQy42au
	 9P9UBcsASGtifU8IWFL85gznHLgQHHY+83NhA9gI5n9zIdn5bAUcQT32xvu6NNX5+Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=QeTk+zAVG9gJ/bXXnFlVbKNwipknNLy3jtswmlBDZuk=;
	b=AuWU9ClqAVAmvQXXlJiha5e1908KDCw6k294SkaKVZkUUpyAqre+H5Y1JdwnH8W33gNC
	 R2x5NXfgJ7jXzWngu4LcAlyRKHh5z64XY6L3hHChSeiFFEQqCNIcH5Hrtk5fjV+6fwhrD
	 pAx32ZBfnc9YdHnKhibAn996BPRdO0UwixK9A2rNXDBz7bYn9BkEPwjQgDLnZMqCA8X9p
	 QiwGWfMBAneAluRxIvj5CnuGwntggCKuQICPxUj8JEJeJxxOa1YZO+uiRh2sj5w6o19vd
	 BUywxrwXHteQVk4jvDOfmbH/1Xbe9sN9Trn++rWKmDcX123wthFn/4tSyzq7HNzVPEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISrBu9CN;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5002606A327
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 16:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5002606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ISrBu9CN
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so1125495b3a.3
        for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 08:59:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440380; x=1798045180; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeTk+zAVG9gJ/bXXnFlVbKNwipknNLy3jtswmlBDZuk=;
        b=ISrBu9CNfO4veK20gFGCSzJxFN2dDkrZ0nz/helaZkefIi0ULK65jvLlN4S+sDXJAy
         QlqB/I7XHQ9ZGDWgRoPbATd/YPaUiqXNa9u6y3QlZkhTCU3ipwyirwGr0egI+Ee032A4
         0X7GegqC8IzP/w3S29Tj9ZT9JDsm3YwAhGMY2NpkgJpXBNAVfwKWRDBeQT21tOI3iwTS
         IlCVu9ApqT6dh+RJydWXP+fMbXc5DEjA1gTdUoVz8GIgB4HxqEqBpO7GR9t18fcgGtAs
         HW37dZrcaM2pBZGKm5TqTwYlhJJQD0K/DCjxKpUJH9s32K89tnEe2is1n6LWwHCag54b
         T/NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440380; x=1798045180;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QeTk+zAVG9gJ/bXXnFlVbKNwipknNLy3jtswmlBDZuk=;
        b=IJIvwE7pM6ZXRKoE+F4AvBn9/Ef4Fmls68uwvqtYGdITpdEUku8mSHMxMYVK5/h/ot
         tIHvOm1LczibQwGMIDPqE2DyDQXrScbXlKOgRfrqppWPG0IaAkzxhFN5j78gotiVc3TN
         +kHPgHYjnhM9JWdaezyHt+8IfCwimoBwDKntMJW7vLj0KtKVbK7uqIjBbMJVmgw5dRiV
         sQXPslzgDRUZlR4bE6+qNzqGEYQtd6G2IQ8/G/eyJGuqZPUlnbOc2uGzeTlYfokc1Kqc
         fZcD5FkxrU1wSH+tn275OFU1R7YR4Ab+BTduFgFKMSr4brO1ZJDJcVmww5JtltOwEKhM
         fiDg==
X-Forwarded-Encrypted: i=1; AL+hErEP/zHbJVxXz5FGw3iMAeoU4cyeFY0i7ACIFz0XpKeiQesu5Wh1dj4EuNYdcu9m80p5BJ/qMyn3ig==@vger.kernel.org
X-Gm-Message-State: AB4q+uEkQs0Tk4p1jEhWSVzgJJds1xys3VXq4Ysu2eoLsBygMM6aqkX0
	8WPF/aPa7cx2qEVisj5iUiv53a3eO8ro/BByBnMo+bwQ9Uc77AQyxyE7
X-Gm-Gg: AZFdTZdBM/uFGp+CFX/Jkv99ImEUGYskA7XH8TvF78Yqt/HUE4Y5dd7TxXOzMf7cDHX
	GgeIag390T48Kh5Ei5n9pXHyp/mhpjWde+4GcxGkIHv25SXAWtVHhQdOzZq8+qkDFOOVOQJYVM6
	vDBKKboLX7HmQWVp9gYryIzVMiYVVdMRooBPws8x9Ywuadfrl1m3h5eE1rtJnyLj1Mlht48ehdJ
	4KtHShWpJtDQBYvw39RHCoZwmKjdDfWB89J3aRVurROnr1oAT+PjgK8vF1Uc9j78lBlRQ9mgYv7
	5ZmUdyiiWhiHfUgbtRG8tTdPEL351rsw3rZZFVRXflKPGm1SvU5h2C3w7gKlO/Qk8jsR3UNMd1Y
	1vYU/jlXfPAH/FdJYdu8CW/JOMXqomA1v/l6PT3LUm9Hm3tdMybbeUgyWyKCfHBfcWxiPcZKUa1
	2RDTCbowD6T7WoSA9S4K0fgAiV/FRDxLDyFLtaW0wahN0kHVv9E/nL5o7Fi3zYLCOSotk2RpZj/
	/Ggn1BNumXCXRes10DuxxVf5maxkkZFEEfaP2gJBp1a4d67Kpu9YD+E0gsP9eytRUoqJSkpMtsb
	D77y/voVyWW8yGeHpCsTrkUjJdmszMKSfM2/1doSkgse9lc=
X-Received: by 2002:a05:6a00:408f:b0:8e2:a5ee:b3bc with SMTP id d2e1a72fcca58-8f08c547ba1mr2780461b3a.19.1797440380039;
        Wed, 16 Dec 2026 08:59:40 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703654sm5984035b3a.19.2026.12.16.08.59.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:59:39 -0800 (PST)
Date: Thu, 17 Dec 2026 00:59:27 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, rui.zhang@intel.com, 
	lukasz.luba@arm.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
	dlan@kernel.org, troy.mitchell@linux.spacemit.com, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, p.zabel@pengutronix.de, 
	me@ziyao.cc, linux.amoon@gmail.com, shuwei.wu@mailbox.org, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, linux-kernel@vger.kernel.org, aurelien@aurel32.net, 
	srini@kernel.org
Subject: Re: [RFC PATCH 0/3] Add polling temperature monitoring for SpacemiT
 K3
Message-ID: <bsbtm5afdsu7wkt2dfdqk5fzpftxb5e4wqiuy5q7k734vxrp24@dyqjwlpwjur3>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>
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
In-Reply-To: <b34e7630-412b-4242-8f85-ca32b3074157@redhat.com>

Hi Iker,

On Sun, Dec 13, 2026 at 06:44:38PM +0100, Iker Pedrosa wrote:
> 
> Hi Jiayu,
> 
> I have tested this series on a SpacemiT K3 Pico-ITX board with the eFuse
> v4 series applied and can share the following observations:
> 
> - Both drivers probe cleanly. The eFuse banks holding the trim cells
> read back all-zero on this unit (which I have confirmed to be unfused),
> so the driver takes the default-calibration path and logs "Using default
> temperature calibration" as expected.
> - All seven zones appear through both the thermal and hwmon interfaces.
> - Idle temperatures sit at 34–38 °C across the seven channels. Under an
> 8-CPU stress load, all zones climb to 41–48 °C and decay back to
> baseline once the load stops. Repeated reads show no drift between channels.
> - Regarding the initialisation sequence: with CFG bits 25/26 left at
> their reset defaults, the sensors sample and track load properly on this
> board. That is one data point suggesting the downstream sequence is not
> strictly required for basic polling, though it says nothing about sensor
> accuracy on fused production units. I am also curious to hear what
> SpacemiT say about those bits, as understanding their purpose would help
> settle whether the sequence is needed.

Thanks for testing both series on the Pico-ITX! It's good to see all
seven channels track the load with the default calibration.

SpacemiT confirmed that setting CFG bit 25 enables auto-zero
calibration. With bit 26 clear, TSEN reports temperature. Setting
bit 26 selects an internal voltage for debugging.

On my COM260, bit 25 was already set and bit 26 was clear at probe.
For v1, I've set bit 25 and cleared bit 26 explicitly before enabling
TSEN. There's no need to toggle them afterwards.

Would you mind repeating the load test when I post v1?

Best regards,
Jiayu Du

> 
> Tested-by: Iker Pedrosa <ipedrosa@redhat.com>
> 
> -- 
> Best regards,
> Iker Pedrosa
