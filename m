Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796058560;
	b=JuhgZSRZAFy/kqxmysKPc7iuagmA1MxmWZb/kjAU5Rzmu86iZk3WN0WCvlS5J+xygy1p
	 FqpJ4c8oaGrGfIHCPy4kQMwZ5B2eF2Bv9hZSLpS927ezskjkr5SHxi/PPF78PiWsE0f4U
	 zxv5LahDADPXz+TiwOL3ww8DbV8DVr5MLUBssx04id2aTPzW619O/xQA9gsfijktV0zvx
	 sMPQhk+Y3WgFVr5ffe8JLnCF0CwUCRxBlPrF6g6JtYQqGnEgT3mmzmPC/niuyyf9GYLhr
	 YJhG57NZoxfThjB9wftkj3In0IhQw4CKGryyzuBzueiVQoEe3mUcrAsl80x1j+nIQ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6O+haZYhzMmxUF/z3qPXXLrpiL6BiFf21rr9nO1HHNA=;
	b=iwovmHVCOkyd7wcDCJgshp6X9c2pYZcUQTi2DIWQnPYe5XwuBfMOIK+cgSW/K883BDVn
	 RT6uvqsAtOEnxmfKSlYtgP9uZxlRlm3GdsRlpd5cuHPN0g90+SmbXX8nZrvBiaV01jcau
	 av+zQh0s3KdlmMXEY1dI4Kwz+SnE50Fme6H0n3XdJDgsCVsSKO44qXvrFK0/qF4Bwfoh8
	 7pcEWKJ719+ilz5kFd1hf4zdpIwx0zHgnNJWDf+YMl7laG9c1MNfYxgALOFHDoaKm2ylj
	 aWJJ4+F1ZzzVbNHmpf1v5oilAYsHEuGkdUIrBrkdu/png6b+imWMLW6q2ZRGiFE9twg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaIYadAE;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF14606A683
	for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 17:09:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF14606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaIYadAE
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so6641655f8f.0
        for <linux-pm@vger.kernel.org>; Mon, 30 Nov 2026 09:09:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796058559; x=1796663359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6O+haZYhzMmxUF/z3qPXXLrpiL6BiFf21rr9nO1HHNA=;
        b=LaIYadAEL2DK/bDd8Kf/HcCDBCjuR7OB3wt+tRVHbDl+mO/OPeSRWS5tFpoD3emvFi
         TytQGEUZDBv180grtYzyX5djf2QUqKv1cTmeCB51YrG46hRAQcJO0jQUe1971XGKkGbj
         gjBomzJAAFRRYTL0jG9o/Bx83idv0LakoyI72liWQr2T1XxkZzyplxsNVmWRv95gIm1y
         c0+hjKPcD2Gn8eydzOpcw61KTWChoLt3KKqbCIiULBmosu/auR5i10iNeQNPLMH2v1Ry
         V93NywIAVMFFEY3ZNU5VxFp1xLd+pcrnaNkgfgidXC19iyddcASoze4abQqQQ3oMUjW0
         T2GQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058559; x=1796663359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6O+haZYhzMmxUF/z3qPXXLrpiL6BiFf21rr9nO1HHNA=;
        b=sLWr9agQk0CCyFd/QCuHuEZ7YcYXw0ScT6d67XbHZpctVD3k175B16axo1HEeOufMK
         v8u6ByikUAETRHxhpeyG4M5aSocKlKStz30EAPfNAcPTasjveIlt4n6n1bVvN+vejQO/
         wjfbFFwuqoBIXVQtjz5a17B+WuBINq4nVbBFq6Gy+SqvPppQ99axG6JyZHYQWiChJDrq
         RoIIcxCxj3ZqGxHW5w2qZePdloSpGVB3yELBfgi/oTy9muw7WHV4beZeB/l0CSL3stDO
         z5zFrj7/49psiz2MjRTlF0VaLco60hejoUxu2H5vVvHJ411veob32HOik9yTHC5qKJu4
         BHKA==
X-Forwarded-Encrypted: i=1; AL+hErHtTFvDgOu50yqvoEuexrsiCYWiPqp4xNw8rQvJ4lxhck90ssPPUrzGRU845lreDT6mpRSEwlej8A==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ch++cxkCDoHSg1Hw9DUOFtK9cxWJ0USUmEE7tpKFXpFeZ2VXh
	HJBjidiwZhrDs8AM4Qjr/+YPjRfwvELZMC/Y66zMJ+K6wE949weH0VEn
X-Gm-Gg: AZFdTZcEb2s1jllB1qo5TdX5u9PdwIeLwzcal5vyaBc4kbNaEoae3phZXPQTl9pXfH5
	gzQu+SqccDvvUGWRmoe/+BTqp/pGBvTJBCoHkbgy297c4Q/22/8KjJzM3DhGCgyOV0eCRwaw0mw
	lyCO8I2RbKy1iQ9yDP9AmdPri2ZQgT5dM6dWatoMmoNQtGgnNnqnx4pkgpYXBjbeLt8FlvSVgch
	K3vLrx7QSKrFpN+lQWhnY5fXu9SdAsmHHZ612RRD3ehQK69fd4OOyOB2QFxYP6qHxzHaSb8oOwq
	i2DeHJxSPaDNckAm+aVjq2bAsO4Q0r4BT8bjn/DYJmX/IRqt3nrLShREsqVf01US6pi0mG+4MtN
	QfmbjqJPQ3vj55kAGX420okhfl0d/Cx2fHwkqVJZYeMFUJQ6NlHnXXG+yQ0ZwHXzCkoDXgmGwEa
	mKIQ1MqymYKwYi8mcoG1LTUceI+nxbp7oQWbhfqlgcUdK+e5mUum+rFX9jrUZxm+MYHcYwz3z9k
	0rL/g30DlGw3uXhcPD2mKGAw16k7tgW5MzoErRqFyM3lxz09B+Jnc9dsJ7fO9wZj8FoLdPbPZ2/
	VmRBEUeYOwBn+bI4Y2wJPrsZg/CABBBm3dBR9oVva7cG8uKsf5xRKvmM4M0eZxxhIdH/d0OhcTK
	QWJ4nCyDbT7ntOs/2hP2RY0HNSg==
X-Received: by 2002:a05:600c:4e94:b0:4bb:b796:66f5 with SMTP id 5b1f17b1804b1-4bbb79667d8mr227528085e9.6.1796058558574;
        Mon, 30 Nov 2026 09:09:18 -0800 (PST)
Received: from grig.fritz.box (2001-4dd7-b726-0-868b-9925-e1cb-3b72.ipv6dyn.netcologne.de. [2001:4dd7:b726:0:868b:9925:e1cb:3b72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b216esm1009436075e9.12.2026.11.30.09.09.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:09:18 -0800 (PST)
From: Vladimir Kanishchev <grenudi@gmail.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vladimir Kanishchev <grenudi@gmail.com>,
	Georgi Djakov <djakov@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/8] interconnect: qcom: implement support for MSM8998
Date: Mon, 30 Nov 2026 18:08:51 +0100
Message-ID: <20261130170855.3784416-2-grenudi@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261019-msm8998-icc-v1-0-c2da3934b6c8@oss.qualcomm.com>
References: <20261019-msm8998-icc-v1-0-c2da3934b6c8@oss.qualcomm.com>
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Tested-by: Vladimir Kanishchev <grenudi@gmail.com> # Pixel 2 (walleye)

Tested on a Google Pixel 2 (walleye, MSM8998) with all 8 patches applied on
v7.3 (b4 shazam of this thread), together with Konrad's "Assorted fixes for
icc-rpm" v1, which the driver needs: msm8998.c sets .qos.aux_qos_port and
does not build on v7.3 without patch 4 of that series.

Booted from RAM. The providers probed with no error in dmesg, no oops,
and interconnect_summary lists the NoC provider nodes with
c900000.display-subsystem and a8f8800.usb holding paths: neither MDSS nor
USB deferred on their interconnects.

That is all this shows. Only the display and USB consumers were exercised;
gpu, sdhc, ufs and venus have interconnects in the dts but were not
measured, and no bandwidth or performance was measured.
