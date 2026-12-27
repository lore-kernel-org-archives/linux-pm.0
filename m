Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415195;
	b=zh/jbG1ANlXtENWQz7X8/+ld7jLI6zA0tNJNP6MrY6AVk06jSmyU5UWsuQ2pGt/ia/H1
	 rO1owkLKyPB5I7jHnijdaIu8p/ZSqIoihMJxazxoukj38qlDNB4ugl+f8oNTvgH/4RslD
	 xvJkc1vf8Bj5YOUhEPDL26fwLtVl6Ei9yC85oyt9JuepX3ynmEcpnIRM7HMiAgyb4zrhX
	 HMMLpiKjbHkTpq/xPm6A/6QEaDXVwAHCfRoY7eMHkJSQAWUtq5vXZGzgdWuVkNMMUbR+d
	 j5DpKwNorlY3bfwmsH47NOuWaXhdjQwr079/vWmuv0u6MMujxkCuG/65Di+OhIG8JTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
	b=HSP8BH6YpisBhXmBknQOYzSc8ft62BaN2qhCnwpvVYVLLN4mQMAX6qLQ2fEAUVnDQ+cE
	 DGX/JezVwnnLibZ90dFBByuYN8LIodIcFA3TZ/4TwTOVDNj+eBEc0rjK8Q0pLd61+F2V5
	 HU2aLtVO+52C8l00a+Nu1446TQ9/xXTFPYkPwUjiLVE/kJzLLOXX3dmvX6rzQL8RroOLJ
	 Q1uQOb4AOPxLtFdKBPP7WpiOdFgm50Pk8hdJesUzjOUiER4ZABvCL+qApTXpjNE3MVp0c
	 /M2mc/zZZJv46UUOVR2xOp0Y2SM8h55TT7IPIa1/ksRS5c/KHu7NlHPjWxPThTBoaew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QRKBQsgt;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86B10606A338
	for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 23:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86B10606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QRKBQsgt
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso29840715e9.2
        for <linux-pm@vger.kernel.org>; Sun, 27 Dec 2026 15:46:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798415193; x=1799019993; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=QRKBQsgtV05SpEMHnu4HkrLyPu2IcXv0XQ1hUIAOz2k8oEeVywvguTE48ExmrPGhhR
         7Np1cWP2h1sjltXfnRifOdjVgD5SPAmUTZA33j2jA1kcK8mOSJ2RliOO67UJO+7PPv9t
         zP3TW73Ic7faruOi+yJm6gXgg2VtwIhtiFWXvtjtMhMyqZpeudaKE+azbmzafdno3tub
         jkdkbAR9Jj780nhvO8KUCAz7G53xEy4LpPvMEGpJHny48xybTvSGLMSbR7wHnMvsFwde
         2qoNB65aRLSJdyCRmJ/17zW/0xLRb7Tl5KCOM/14syzsDZCDDk9ROuOizBfjj1rv+d5P
         khGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415193; x=1799019993;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XANjql6hpz8rvao7aPhKNK0inNGaDnx40MjUcbk2p4=;
        b=qHLyQrcPvy82OLpAx7RMnuotBbieGIoXJxsYnWy0MMzJetUxl3jg1wLPUN51ACl/jh
         jwuFHaIG+9I+hRDjeHXUN0q8gVVZCSvDTxrC2PoLpCN6XtwTxX/6q2E7pqHzTG/TZh0C
         jwELHPLlLmBQCKeOK7mkbVdBwicYOm1OnZl2DeLFnR6rPbz6ETBhG/xepKUUWxZfrUVq
         kquhQAW/WDiXVYKABKbsX1+PULT+ezecwVQ8ZOv/Bc/TJ0pwX3qNlNUVgC6FAhUlq7NJ
         FfFBEWDwpmJE1mmFPjQQKMwdRSd2QtvbOW8fFi2R9/K3mW7y51Vmm2M4/Ix7oNFd8+uP
         FEjg==
X-Forwarded-Encrypted: i=1; AL+hErHBc+STWQrxvYOC7tVZxtp6czDw5UtOrMnI/SsmbeFQ3imhH14Lx3xzWuGHgEvoe1siJX8Btplntw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGM3JG0O3KZNLn6npB1tk+XDMkbDzCwXWkski51YlAReNLSIl4J
	JGotH2Emcdl204I4hyOnBibMdIFVv4kd07JH1VWYhFJsmJ3PkIGeMoPZ6emWTJcshb8=
X-Gm-Gg: AZFdTZfnqJUYCl6wn5h0thEGlnh4scfOQ55NwogSdGBfx5b+aKfQVsgxjK4eZjL3sQ3
	VIztOROz3Sw5YbaRZ2MEQ9WZj6UoOcF1vFvfNTA8gYG5AmO1+tKCxVlxqLppuVesFUEEaqNwA/q
	EUToYlYH3LCqgMOhfCE2S1Maf1hCoxv/tXgvwkgbN8fq7TyEHoDZS2o7hC4eb7hpyeJuVMmlQ2/
	eBeNmzc9WdMCiuifHgjiqwdikqjAARqA40qy2sonIHqutYtKPIevpEiPHDnwAhpvRpTqRFHJQWm
	6ejkzQ9Sd1mLkYnp8ZB2W0EE1sNSJznJFqbgYmoLkz63Re12+6eDwDWY20Q0efseD4tRElBFYoc
	o0O/FzT/x8btxhwQPMhCxhYFDh0fLYHWYGsV6HfVVm79Lu+iMDoO6HhzAgCPc2K8axdfXaeHOJ5
	p/rn9ImQU4QfMBQeDJFppR6TM2c7UGVx6zgT8WEuw8KvIxiuFEvkzzi0RuhoYloKufyOTsLJNkU
	LmMa4IBFyIhzVXq4o6M0XTwt/MrnBODrtuZSwF0ll6TrLVWNaQR+RzD/rQGx3bEHQqewNMLpGJ1
	33xEq2dyUJm//4O3voZcQaAA7YN1YCrRnYbEnia3A492Tiy7olR6p27qXabA7Q==
X-Received: by 2002:a05:600c:4f06:b0:4bc:67b9:d1f1 with SMTP id 5b1f17b1804b1-4bdcf8beb44mr289497765e9.7.1798415192925;
        Sun, 27 Dec 2026 15:46:32 -0800 (PST)
Received: from [192.168.0.163] ([51.37.238.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm637774855e9.14.2026.12.27.15.46.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 15:46:31 -0800 (PST)
Message-ID: <74ba3a4b-f1e1-4695-a0f7-8897a70548e0@linaro.org>
Date: Sun, 27 Dec 2026 23:46:28 +0000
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
Subject: Re: [PATCH RFC 27/48] regulator: qcom_usb_vbus: Support devices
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
 <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261227-b4-spmi-pmic-flat-v1-27-b3488aad9392@oss.qualcomm.com>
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
