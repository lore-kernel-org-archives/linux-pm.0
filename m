Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796836556;
	b=DWt9A+LDR8zPnj8FcbG185Rkia6OiAxTFdsgvtgGxn6aivMn8NV/lQ2zCOldz5XVKwXb
	 MxYuMPsiea4Kpz0WvutPRilavvvNFA2k5IsSUPIAtBeYH3xubTty4G1pFRU1C0anWcawx
	 vTTiFFmv+803EnUSzGd9fcxgUDiTX19QYskM8K2+4j3iXJ5IAuKz3q/jVPU6N1iYLUUXJ
	 eYULDKO2n+tXrt4W4VUY03dUnOalDr81ZaeNtiio4BwetJknpljR+vPM+BTL5Zw+ils6V
	 vOJUVjdcyG5UYGmJ92pIN57MrvTF6w9Gf1lHkt7WCM11PkIxJMq3OMLVMjaHAwHyU/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796836556;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HJ1ll44ibahCcYil6LAsqW44UcjdJr4r79vd0mP3+ZA=;
	b=DUVxQzGtoy3QIL40BLubo41WEfd+nbdFR7wVvdwGfyO0MwfqqV8AddZOggZI5e4NYU5T
	 OL8ViNssqXuiwmA8NdEVOWVLRWsL6E5Y6ts9xQnZ/i8wfqD+MQZDpXxUO4QP2QCOCb012
	 lXASktW0nD5bGFbcEngW+NRxDop1/lIipN8z38nv8ViNE/FPvvpUwR4UYYLBMSxIGvg8/
	 wFueV3clNee+UunYJ4zcwNX+RqcFLSeMhg3fMFsYlZ6ZtFM6vcbTkZd1Hgm2uK/ZE7sXv
	 6bzFFiaXmT1TIr84ydJGiB2h+7e8LpylQOKv06JgSOKXsEmv+xUaCf7xe0uZK0kObaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uci.edu;
	spf=pass smtp.mailfrom=uci.edu;
	dkim=pass header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=eoaA1inS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A165606A32D
	for <linux-pm@vger.kernel.org>; Wed,  9 Dec 2026 17:15:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A165606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uci.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uci.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=uci.edu header.i=@uci.edu header.a=rsa-sha256 header.s=google header.b=eoaA1inS
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92110499585so10515096d6.0
        for <linux-pm@vger.kernel.org>; Wed, 09 Dec 2026 09:15:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796836555; cv=none;
        d=google.com; s=arc-20260327;
        b=rGb3sltN+tV8hEv2Jlj7K1gCRw6dOX+xkzZ54/EinXmmPZSwokxDRJg268RcDmnvbq
         oOhCnVFnt844h+mJrWM1+v7gom8q4HOFVUxR55lF6i6zqRkfo4XuPD5gnDsz4km3o4Ul
         TXlsK1Jy7GNQ/zkpiFoB1+Xl5tG/Ufzdwc8pG43AGwmzOlzMcqbtQFy3I73TcC6SqejZ
         a2GpxX+d2Xx7upaiSbClfSS0LQtpS0Zu3QnrwIkWvZ1cOAsB0uu/mB2l9pCzLO7FP5Ch
         GOsyJALd7JY2LqdXMKoPXzyypbpDYxP6FudEkIm3buUnK5PhCrmkWaap0XYIKjU71p1e
         Y6VQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HJ1ll44ibahCcYil6LAsqW44UcjdJr4r79vd0mP3+ZA=;
        fh=4eHGmqFv2NqoLCZWIqmy4tCKPoIOAwJDTGhHL+J+g8Y=;
        b=iMSCKxd5+OfltagM3nK5+U7IPcl3ndrbdLz1tUHPQBsm5nHax/qvtPdzmb2n2VhGpE
         3IeQdBTOylNKthiEimgbZKM7nlXeusRzV71jCyj2M/dBPTOH4w64sFAJ2WrDklZYWQYm
         P9RjrkrUYtwZwuSAxJ4/iMUzFEZGOZcEcxTeachtdPvx6S8b9SnL+tdqiuI4QKOdFNn0
         ECpP0DOgQ7C5AhaGpN24reGPN3f69NhAb2yVNtqkQwptyn2D0xYZ4B4WMl6s51agRaEF
         eSDsQdAEudC/nSAh7m/y1+22ZTMDU9vnKDpgyDxdZfqB5fxpFPwd6nbA//3Czko9xQX1
         GSgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=uci.edu; s=google; t=1796836555; x=1797441355; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HJ1ll44ibahCcYil6LAsqW44UcjdJr4r79vd0mP3+ZA=;
        b=eoaA1inS+jcM3ZQFdEwO3P4fL7gHFvnndMfZ5bgYN+EfsgWB3o6JDbcSBSAmsKgnDI
         MPAenQnHuek+icM5H4uf+5Ea9WI+hQSgIKgSljXAmBOPvk0BVOM8JhEgFhTWnOZXNXz8
         bYoTH97ne8vT13FgrF4vq29MKTWGU4GVgWNiwBLbb4JTskxeM6CNdrpWdW/XRZg7sAzi
         V810tvmLnoGwUkHR+YuWU02+3DVeO3C6pnC4YvO4knQiJC5lk/ieuQjZ2U7EHhJOQ6I7
         2QaSh3omduSEMdj/b1e/47oVc7ZY7ZsQECe6ITDaGSIymTtM4RvbzlzzCfRNIvVrV3YN
         vWug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796836555; x=1797441355;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HJ1ll44ibahCcYil6LAsqW44UcjdJr4r79vd0mP3+ZA=;
        b=k2MYnwJoqZg4jRU89MwIecBipMwnevcpFAhTHcA/aXT6tDbC/ogTNN71Iul49sEIkp
         CQC8UseOdZqLqcvpGzNN8J9bUplLHIZlPmHwSC3LPPyhvv7xwy9PDpbCCd7rW/4/TPiv
         VZGFYBHV5Q9jkls0X/fFcPjofyCMJdKc8hJjadM82oj9zQeBW39Nn7MjLB+3hxLQvdTB
         9qIIStOMPaOXAyh7vePabrpC113hpInbYsKXCOg3fozz9SDp38yOZvGXQ4NcPpKotpQ6
         cwrcO2fhbV12fr8jINd8178mrhZLD6E+u2M2la70n9bCyfykQ7gmAtce4Tt0EyXBZWbP
         7KKg==
X-Forwarded-Encrypted: i=1; AL+hErGMWvQwBgAXLO57do9YrIhiKTQ44N8JkCFY0YCa9gRruEhetmSaN7HnuRbabVmouR6ZntcZfQKN/Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFnbX12rvOZrrz1iXxSru42yjW+4Vn6hzcJ/1RtRArhA3gTe5QY
	qrZjoTTGFsh1zkFqCaHzj6+OD3WD5IHkP4cbyTJ2u9PWHRY69Tjds11SERW1izMa42j9de6xuob
	2L5oW7l4wii9di1U3pzjbAZMY4vXinu/fe3II4FSFDg==
X-Gm-Gg: AZFdTZeba3BpGSrF+S8wDt+ywxeKVATPE5VtaL7EonPI0Q4icFMEnDJWd6ZTSXzSPtA
	q5Nyn6u1nm56Qdn/t4vNAruC1fNgSj6bntPTvN5uyDp1GYGYvayzFQpzFy6WKqLI24Rxz83WK+h
	JFAH9NSHoqUbAXDhLLMlhsJeIcpHg90WrmeQRzEAZYSWWZFPpZ5Ybhlcve1SIOdDP/BYBwEckFl
	DXKU4b1uhTCx1c/Tw1Ke7h/FaSYrxyE+LaorU8ELYrbQithfGjdAp6VrJSNEgsI9bz/6e8b0IGZ
	UiV61b6oEdRcP6miT6XtBpjq5AKERq66fQ8P79chiQgiPk81JLrOdUlZIwMRpHGiqMx//k0cBYh
	f0fFzajMbC5caByu8DUVOqPdbDemYrvKNcM9VPlR1OdgHS7caE8J3zu/nIrJd+longAbs
X-Received: by 2002:a05:6214:29cd:b0:923:c21d:20a2 with SMTP id
 6a1803df08f44-923c36ca322mr48388976d6.35.1796836554971; Wed, 09 Dec 2026
 09:15:54 -0800 (PST)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208233328.213037-1-pgovind2@uci.edu> <20261208233328.213037-2-pgovind2@uci.edu>
 <eb39f7ce-938e-481c-b9d7-c42644242b5a@oss.qualcomm.com>
In-Reply-To: <eb39f7ce-938e-481c-b9d7-c42644242b5a@oss.qualcomm.com>
From: Priya Bala Govindasamy <pgovind2@uci.edu>
Date: Wed, 9 Dec 2026 09:15:44 -0800
X-Gm-Features: Aa3M54pCKmSNxI94MMNpGiBrWawEwMojpAfdyHCrGKW6MqHL-kB2lbYvWdAKon8
Message-ID: <CAPPBnEY-T7+QbZsYTOOML-9=3yWwmLBT2_tg_aC7ovYW48rR5w@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] rust: rcpufreq_dt: Remove unused `CpumaskVar` from `CPUFreqDTDevice`
To: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Cc: rafael@kernel.org, viresh.kumar@linaro.org, ojeda@kernel.org, 
	boqun@kernel.org, gary@garyguo.net, bjorn3_gh@protonmail.com, 
	lossin@kernel.org, a.hindborg@kernel.org, aliceryhl@google.com, 
	tmgross@umich.edu, dakr@kernel.org, daniel.almeida@collabora.com, 
	tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev, nm@ti.com, 
	sboyd@kernel.org, linux-pm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	ardalan@uci.edu, zhiyunq@cs.ucr.edu, dzueck@uci.edu
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

On Tue, Dec 8, 2026 at 8:28=E2=80=AFPM Zhongqiu Han
<zhongqiu.han@oss.qualcomm.com> wrote:
> mask.copy(policy.cpus()) copies mask into policy->cpus, just like
> cpumask_copy(policy->cpus, priv->cpus) in cpufreq-dt.c.
> Is there a reason to remove this copy?

My mistake, I thought it was unnecessary. I can revert that change.

Best regards,
Priya
