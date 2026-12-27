Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415155;
	b=rq1caLT+Nv5m/3jWwUaVO00wbmL7aQb4Ls8+c6njMvQwP2556for2XAFPHLz3RdGLrNz
	 zK+YLxITurd4V3lQW9GDjJD2+79GmRD3OJmzOVA/y+X0cJAi9d2p9XFzZ4nsyJcimGOs9
	 VAk4bIo+Dn5V3PTuhYH8PXDhmIJWEOKSlxY2KMt5n+HZcHr1DeAPsrOFJe5c5+xypwHTX
	 0+PH0nowREnWqstIELY0jxcQJ6EHFZca1h62dyGhbaZ5If+T1zw7uGaSTERzokJXrEaPb
	 v3B1gHU3Z+TCospmEVzIbry3xEbrbdbBzvgDQgIlfRhaKCUgTxTruBF8JJ8jNWPzWRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=M4ysNuB2LKr5y+35n72a7kMv0vPY/nkjsg801F4PK3vfcwDL9fyqzDqEYp4Xd/N4RE+K
	 nCMlOE6g6qZlUvDU8cNvOG0AV3zV3bPJ/gF49b3Xr2qikzl7wNM5vudh6wfywNs+pJPxW
	 OuZsPnR3+xjZ6xjyDuTX30cYnsqzzt4gSoEM5yXciCJ+IZHZd29PSn68REoJp5IGr4hm/
	 UCTlHlYjyB0oxnzL3Aq4z+Ou/vAniL/etzdKEvwH0P47P9ZicneYiLwFJTp224F0BDTeR
	 ZcHsu9WROL7UNVVH8ZIVb4E7Yq4LT4blCIh/rUmDSRyExe83sQOPEEb5fRnBjb2XBXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F086606A332
	for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 23:45:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F086606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hWq3vKPG
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso4421899f8f.1
        for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 15:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415153; x=1799019953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=hWq3vKPGaY4FCSR1Ls+7zTe7m1SHMCb4qKomSk9YypgVhU4K8L5WoCrDaFeZ8ZE646
         ybuEu9Cc3icxKqwojvOp7XkKSx2+jourEqt4e7dPydRHTOqvLUbxKy06UwAhv3mjUUdh
         JdvZhBYnssda6JfwNFDYENiVAkhGs95TtNML3bwLaoQ2R1vQRxHe+bBaNFdSXjM3/7Og
         GEzdK6cYu3TIhq2o8aXO5FY0yWmwILl+YFxoNHfCpsFyRu9DZ3oeJSLEaTU1KclcfC5K
         lwW7EsFnQQr4uASQ5GYqoQFwMqv1v/rK3J+vm2Ltfk1Dv0sy5JQ7+zzM3X0DtMGlKo+N
         F1jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415153; x=1799019953;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=VRRX8kXpxX5BqZ13F46cvd0lW+AoeFdeoTuWd+OHeb8Ic76GLz5Rotx2FvNwHGJogG
         MSS+il9Fg3akoSiDkjUghl/MA+hoDUGUxsziQlcVS5fM8edBcwSXbKDlDHuopdo4i6QB
         Dfj0j31zqcWBVX9JSOwsjYsNxt/dskKiPVbzELd1f9G5Zh5Gsnp5IhskFP2k31qJwJkR
         9T/H1p8nUlhx5oN6WZ5tGibwqX0pREM76S2r4u7QaJFHn4v/0MGulyHncFiDbFn/KdH7
         WdoIleogHuQ96VsozKGduOax/7ULXvH+VJ+VbLOe2VejOZzcU9gPDLFos2dkFGhDTBBF
         qbog==
X-Forwarded-Encrypted: i=1; AL+hErHUe1136pSDeNfF9aN3iwrW9AtFguMKLagKRlJR+hNo+A9smF7XLpC5mrL6AiHC6wXP7pm4NvkkiA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGxtBp+0MPKlKqkAsUtMXm3tSCEq6F/TmCHxvtBIsmQassCUphW
	lL+KHvWd+kWO+4DyhbaGSAehLJ0MVn6ca9Ok1U47t09yUhddo8yR3q40QKBy9ehlAnU=
X-Gm-Gg: AZFdTZcPDB3G71CcJHpL4PC2YBVKUHxg56Oo4l75sbHCSLAyzjrKVghlUHOmevYCBke
	gEkaZ9nJE4Urs/oytoDvggScNVMZBYVd2pgl2125K4EtSR+zImvJvl9YD3KAr7+I4L8hakNqoKM
	MYGTkrJFADkX1eGyAYIOmAPRppzkWY3yF7wrGEJSaNEseNTWkdu5zaTTToAyhZjqxyimGqgln9r
	NY4R9rCGrSuOQRcM55l87+3ZZCKg0j9NCzy1IPLsCakOqUOXMSscZxJWV/wq5Y04j49/MAkR9Zz
	O61UNh4X2oMxw9Drh1jErB7js3fxXsbLPNNKqJPnnW/Xzp5Bt5/uMK0hLMNfy8k14A/NoA1/ea4
	8rNRs5SqNzbMQwrHLxgXTI8sPMA8dQ6LOihq0lDG0Esb7ulyqa04vipw+4fgIM51JwqWL2IPYxf
	mJ+jFqnASuIpEUysiffISrP0qdYplzLLXSpd4Pe1LV26gnw9xDUxfxpoVjADYC+Aaa79vKMtkxL
	qJWmCpTGPszthbryl12tTt2Kc1VMCba1XL6Gx3aEnt/ckDYXnrp3JwVnBy6dr8yMrpiZoKgDjHu
	0VVO01GiwGpEt0PJDUFvx2gNca4t/X5hHAkMuNkQTuubFOErx7ngJW6SUDv8uQ==
X-Received: by 2002:a05:6000:26cb:b0:4f1:5768:1419 with SMTP id ffacd0b85a97d-4f157681581mr14981152f8f.57.1798415152736;
        Sun, 27 Dec 2026 15:45:52 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm29834605f8f.29.2026.12.27.15.45.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:45:51 -0800 (PST)
Message-ID: <857ee496-0d9e-47c6-ac94-640e9f30b36f@linaro.org>
Date: Sun, 27 Dec 2026 23:45:48 +0000
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC 28/48] usb: typec: qcom-pmic-typec: Support devices
 created by the PMIC driver
To: dmitry.baryshkov@oss.qualcomm.com, Stephen Boyd <sboyd@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
 Pavel Machek <pavel@kernel.org>, Griffin Kroah-Hartman <griffin@kroah.com>,
 Bjorn Andersson <andersson@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Johan Hovold <johan@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Srinivas Kandagatla <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Bartosz Golaszewski <brgl@kernel.org>,
 Linus Walleij <linusw@kernel.org>, Jonathan Cameron <jic23@kernel.org>,
 David Lechner <dlechner@baylibre.com>, =?UTF-8?Q?Nuno_S=C3=A1?=
 <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Sebastian Reichel <sre@kernel.org>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck
 <linux@roeck-us.net>, Nam Tran <trannamatk@gmail.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Heikki Krogerus <heikki.krogerus@linux.intel.com>,
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-leds@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 mfd@lists.linux.dev, driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
 linux-gpio@vger.kernel.org, linux-iio@vger.kernel.org,
 linux-rtc@vger.kernel.org, linux-input@vger.kernel.org,
 linux-watchdog@vger.kernel.org, linux-usb@vger.kernel.org,
 linux-sound@vger.kernel.org
References: <20261227-b4-spmi-pmic-flat-v1-0-b3488aad9392@oss.qualcomm.com>
 <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-28-b3488aad9392@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 27/12/2026 03:55, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> The driver depends on the device node of the function for the register
> base and the match data. This prevents it from being used if the
> function is instantiated by the PMIC driver, as such a function has no
> reg or compatible properties.
> 
> Use the helpers which support both cases and add a platform device ID
> table, so that the driver can be matched and loaded for such devices.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
