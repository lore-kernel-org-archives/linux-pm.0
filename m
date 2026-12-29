Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546052;
	b=wSUX/vBanNYhZhy+cO4YLzDSA11e3nQPrVgvNYzKVq6tKmdyEAyj/t/4k561o3JY+KNs
	 HC+F1NjFbSssSrk50jcyeBB0Kp7oSID0HVdUsg/dO4KVywjY+l7qA57oJvOJ8niJzCcDe
	 KYuB+jw2c8WI7IwrrIJkZxHFtVSINAa6ammyb5czaUSTshmaNtZm/76tajOuU0VecjKK/
	 35xA4D2hKTtzao52PyFYcUUREgL3EDaLDDk/qEuPScvP3ph7BRzLWjcrAYbd9xio/QE9U
	 0e1Fkau6xT36Qfy3qQ8qsh20ewp6VTPvotCVRNo6UBTkzEtph3a/3j3G3aRmlGbpDUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+jGx5VVgUjev80xV9ArLZXenRhp0mPeaWIttFJBlqts=;
	b=Z/idjSAdqwkyxaO/YGLsDuKkPH+FhHMEMDqBnjauX8O6WjKNz+VQacNtQ25j+UT18aqb
	 ce4/9HO7J+P1lezgfp/Lsu7KO5DsKDuz0kpuIA3qXAnp8eHinMlCXYU4do9SjrzhDXMT4
	 w6Bxt9qW8W51WIKhRU8lKcLrn1fu4TKG/K/SnmuTdc3vQygzvC2zQAU4TOyD99JTLemKS
	 zCM8dQwhNs+mHqaAAjDy0x/C2fbI2/OjTDyVybn8/XUYkNzdkeHbL8T7sFIpda0DNsfK0
	 U9ku0/DCug9Fdy6tnJxTZctHSquw+BkGUmhJHLnuMDzTZxGdC+gOHwcICuvMAL+q1Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joZWF+EJ;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A57606A330
	for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 12:07:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A57606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=joZWF+EJ
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38d1f92f073so3172454eec.1
        for <linux-pm@vger.kernel.org>; Tue, 29 Dec 2026 04:07:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798546050; x=1799150850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+jGx5VVgUjev80xV9ArLZXenRhp0mPeaWIttFJBlqts=;
        b=joZWF+EJE+gSE2bbEpRc7h2BAYMCVQrehHkJUFk0nEtt+Q3uUWIisadniMt3MtFol5
         nxAi6WIUyLAhc6H28ubxr/wXiROb+T1RxOYFn56P4mrZlljeV8lnCtvxzaNX0TPQGJM6
         LvTjsnYx9E6EunYReuQ9hBbooWXvi6oAHawwMheO6mlZs2iABjS3I9Ji/BN/7KyeNJJ8
         DXnfkz/HFsCdUB+a5/fpsxCbahU/iq5OIvOWNW7bMSv9m/fnR1MUrcjqUKyNLHFP1YOJ
         nNi/8Oa+RfTwdlQE+fKqzs9ftiGHT7OwNiB/drfjJ1RgHAM2/LP4Y1/iZPtqLfAcgwbz
         DHOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546050; x=1799150850;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+jGx5VVgUjev80xV9ArLZXenRhp0mPeaWIttFJBlqts=;
        b=wAOQAXelTVy+Zo1njQO/hRLYvi7zH/9ZvJnYjEDZIR+pFKd4uT6S1T8sV60KA5K3Rf
         HNmwqYgz3KNFU5G1JU7EjjTaRw0r6QwuqdcTMslJTTz0qFZzprLdfD8ClFTH+jJHQfvM
         K0wXVwYPmkiXGmZxvCtryGh66BS9oSdpDXdo8RpUyq8N6+mMHQCIdZUYcfg4T3NW5aTK
         GiEu7U0xgioL8z0ZIMfA+GNclmJAkND5xApoE1QhDMa7gU+tGq58FFbG6oFX3zSWBCQz
         o2ZXJK3BkH3aXHh8BzCczGp0/dFst3gQy9o4o5dAoA3pa0MkgeTXEDDnnUu2Xk11eYZ5
         sf3g==
X-Forwarded-Encrypted: i=1; AL+hErFzYclSGiL9Rdfr3Sx0odi28v83qf4d/6VR++fh2y34Wj9tLuIS/Kr2KnHmVnFBjN8lpYld+oU6wA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFmjZwe6mWq+I7urh7BBZP40e3uG48+762AYw7uI2ypBy5LrJxy
	2p6RGpXEE2CzfIo5qWAskqsHyOnLuPxaIv/9P762oaS9cFLnJjfSfjgJ
X-Gm-Gg: AZFdTZdZCZjqTNp7fprLeFFLOsCXwhR/9C6UdLO9gc6xSazRhl0Ggx8jxXBgKpEOVO7
	vXJmYPrHkCDiOSLEBf/M2OkSerD1Zmngu8FPNB7Z/GN5CUv38G7hfpvuTHvg5Dwy3OiPIqNOXbJ
	IDIuQnJoS/MqEs252UgHlSSZuktdXe5DPUJOIA1f4Yic3gziyN4G63EKhGRhqNah0pbAF1B6DZi
	357jLKDZPHZDXdktSyrX5BFK0UcCWSaVxKV3/PEIlHqw1QkZ3xGAsuFF7XMJXz4YBWPseaSx4gp
	Y/FPkjTvvJ2LvJZWNbdBdiWVJaiE3c07L22Kfn/Fgt4ZH0ZZTWZOuaMWaOJFfkuZ1skiaQmwhZR
	fpFnFQD5AJEf26hYJyALR4argnoUoENv7p4RAtnGm7AN5FVsC9mGqw9M1piGI8qHvnnYWNiGW19
	xVl5AGaEapuGHuepiq9aSkWRLXGJaY9VL/aJSwjJ/htXuslg+WQ0VGp9tT3i3h6pU1WeJsq7Cmb
	AMkERFV9yT0+tfLIzTScrGyBNfoLXNpVvi8wWfPNby4g0XRGG1nN8tSc4xwo+geuOfvx2PO2+EP
	xuiuQnHI/xKO3aPokzH99ZZ5ZAIhDfdn7fkG9PW4+51L0L5hIiUQXDDP0GaqrwElYkOzuKF1rm0
	05H66p+4DqLsyKbBJkwouxX6aJvvMpM2sl0o5AcWHycxyq1GulMqLQNVc0zltbVgRWhmcdb4Kkj
	XGVaM7Zlpym4hlHjsGzjgq0DDcvwyQ0jP048fCYGF+rnxLrgdXYuuqz9s7S6AmxG0DNkS3HrE5Y
	/6YUCmhVuQ+sfeC4NIvoimapweyc1nc6PzwaB2CpV3BOI0cllrvuR/AgFXKU65vxUCaOf/pwErO
	+XRgHKYOb0VKZFKi/A==
X-Received: by 2002:a05:693c:a78d:10b0:386:6685:1492 with SMTP id 5a478bee46e88-38ad4b009d1mr25241973eec.12.1798546050240;
        Tue, 29 Dec 2026 04:07:30 -0800 (PST)
Received: from apollo.localdomain ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm62599126eec.28.2026.12.29.04.07.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:07:29 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Manivannan Sadhasivam <mani@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-bluetooth@vger.kernel.org,
	devicetree@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v9 8/8] arm64: dts: qcom: monaco-arduino-monza: Add QCA2066 M.2 WiFi/BT support
Date: Tue, 29 Dec 2026 04:07:27 -0800
Message-ID: <20261229120727.1510528-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261123-monza-wireless-v9-8-450d7d764aea@oss.qualcomm.com>
References: <20261123-monza-wireless-v9-0-450d7d764aea@oss.qualcomm.com> <20261123-monza-wireless-v9-8-450d7d764aea@oss.qualcomm.com>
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

On Mon, Nov 23, 2026, Loic Poulain wrote:
> Add support for the QCA2066 (QCNFA765) WiFi/Bluetooth module on the
> Arduino VENTUNO Q board.

I tested this patch on an Arduino VENTUNO Q with qcom-next-7.4-rc4-20261213.

Without it the Wi-Fi card does not show up on the PCIe bus. With it
ath11k_pci probes, wlan0 comes up and a scan finds networks. Bluetooth
still works as well, hci0 is set up after the firmware download.

I only applied 8/8. The hci_qca patches (1, 2, 4, 5 and 6) do not apply to
that tree, so they are not covered by this test.

Tested-by: Khem Raj <khem.raj@oss.qualcomm.com>
