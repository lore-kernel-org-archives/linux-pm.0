Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011431;
	b=PhcIhiY0Yy7n9ETCMdc+AkodLfJux/M1LMXJSDo0eSvj8BPNjbEwso4cK7jkYRx3HZUz
	 ltXYaN1wC7TjIYJSYgjJkl5XjFhlKH2Yc33M+/1sIP7ZaAN6CB1BUaeO6+39fct98yCIn
	 APqy3u7voQd/Q9nvy95UbkeCfHDMYhnurqpFK87+KpQpw0MOxLLWML03wir/ln8u9Qn/V
	 +Nt753XClPn7oOK+hOb3PERSDiOGCuhaLd4ubbHjSA4eQVIOvhBHRFZPIN0JOM1ChyKHp
	 oI6V6Ul5MLn/FojJ/E0up+fnWrIq0eMRSlRbjrJUOYeZrmt7m9mDh2bl+ThE4Kb6JCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qSeiNQSmdqqWhw4EXIvubLvKBLE627RKb59euG5SiPM=;
	b=fhSjZKKqbchJUplpBBRNsOV1erqLNP870+Z49svoOorw7LTENTePZFjj0dFMuenUAoDA
	 288cHCAGZVAXDeZ3f2/cBGfS1eZ+75MdxB2SAV/1+zTk+7Xwp0GgivSD6svimLxWgfTDk
	 S02MJQXGrPdAjo8gNUVEhvj/J9yrT8osy8NxNzGrVGXPIIh0HtVgpH4mI36bwxmKk4jIZ
	 c3j1BX8pMr+BATxF8RV7rvPx1rn62aRKFUi9BOo7b9+TkXPYsEU9dvjrj/RP6vB9CSCAC
	 nwb2r6F9HCesUOk2UnFCXz+GOfIpiPPz40XICtlLDsOIkiH6tFFvqDVoEO79CNUL4Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b678aEXJ;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33DC0606A334
	for <linux-pm@vger.kernel.org>; Wed, 23 Dec 2026 07:37:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33DC0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=b678aEXJ
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-15ea896ddc8so1999358c88.0
        for <linux-pm@vger.kernel.org>; Tue, 22 Dec 2026 23:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798011429; x=1798616229; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qSeiNQSmdqqWhw4EXIvubLvKBLE627RKb59euG5SiPM=;
        b=b678aEXJBnMuBYM1n12+pfF63jjgdkDIuZmaeQdsT9y2leg0dR6goPeqLbqMBS4x9g
         JjwXI5aSup7CNXLlzTOcdfgrOCPyGaZTwVmB8NVJad/evyEeCY0MS94uxiaYeKchOzJc
         5OhI9LlytWxkFSgq13qNdcI5CuDPXyEa4Rn97e77NtgEtTdLBaBVTM2bDyqxGXuvrOw0
         omKOd8pxaZgfULP4u8vmNU0lAlkrpc4F+rJxVoFJ7BuM5bn/QpgtDzBgnZU1vlqeQ+lS
         aUmiqqF7puPzANSmScKfioBThQjFIpn2IBFk5NAFmQ7RPaQHzMLaxvd4pBsRSwQOi1px
         A2ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798011429; x=1798616229;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qSeiNQSmdqqWhw4EXIvubLvKBLE627RKb59euG5SiPM=;
        b=qFiWog/0kdYOnOXPn/vJ9htmhRQtIbccC+oL4hmy3QNExDAF6EK8EKFFGsFNuEiPXb
         Lz5gXYDU/NWteT12GtI6fEfj8JkatVfSdNqhGzAWUYBdYmpETXKBA9xBmtCGBiwVwrzU
         im5mTEzm0VISjBFR0aHgP1Ok+vnkeL/pl2LAcxYe3YVQBejoUB4cpETS7gxUg80Kk8Cn
         PRwrQYyN6J8pHZdBmnbmq87szaqa8tPjozGxs9/BNo/+OeII7y7gm5ncVGMWOwKIqzGL
         1u7SoqshpFK0AJVkbtzN1tIMW/2JvfSxTvJrwm1/2h4kU+ypYuN0Zg1mxCS9McL1RFBx
         N3aA==
X-Forwarded-Encrypted: i=1; AL+hErEDssHnkUi4m7FezEFupDtuqiR9FACt69eqSvdGEzGlmgHkTbPlYcRZBdl64Np2l/urVzQOkeYhcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uENSeifXXGpF3EaHvH70oDRsflnv/4os93lqGtCMUbm4kVn2jJ8
	q+yLuLVsimLNNaqJmanWeJ0FP2j06K463x2nr5ltRgvgFNrN195oM4IhTzwumIquzO8=
X-Gm-Gg: AZFdTZdi1IQ+XkVdGWBV+ipFC55mbOocqhlCbSw1Bicb/2vVx1gJzus/N/svlTq8PKZ
	j301TgwwKJsrWBufDCL/+7aKJvlV5/cVIoRYrmIpitNDuild6I0Y6/G1p7SrSbUAQYN54iZY/NB
	XpD9pEC059DQJw+Qy9YFgrBbS7jJTPOjlbNhNXlMTR5LnvInmQpCzlxp/5QZunQ6otU6uCM89a+
	REV1eNaGVbdeoCuHW1jCT5vaHthubd66Hchwvp/5cFx1OOUpxLyAwnjjF4mFgxSPcoK54W09tHm
	fGj/mfYlUTlMYggUbzlKhLtNbx1NTT04Br0px6M3X0Tdkzg/qT6lXEzKk2gvhsY8BDL1hi+QLw9
	6AZTdEJyN5sQCTp65il0/vxDHA/PLZREQupAQ9GNNsZVSRALQ5T9IXtsftc6rYEbJpYX6b7oTcM
	fpH/cw3bE2JqSA0aqWpE5aCAKtBl4U3QVKI8LeQBdtreESPYuyyCemmVhSgntB6fioXTnunNGdO
	IUIxP8LFeHBPMBGgSOWaZw8GrDxYYBS0KPE3lghOllqBaWziYFYRZ3sfSb2JkGTwhoU2T0x190P
	DX1Jiu0QhKVkw2Hq6mMNoDX+GD+vx3rgcqTBqL7B6ADKQ7HGTvN4
X-Received: by 2002:a05:701a:cc5d:20b0:1b7:8a24:edc5 with SMTP id a92af1059eb24-1c9b7db193fmr4352520c88.23.1798011429005;
        Tue, 22 Dec 2026 23:37:09 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm42225304c88.10.2026.12.22.23.37.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:37:08 -0800 (PST)
Date: Wed, 23 Dec 2026 13:07:05 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Robert Marko <robimarko@gmail.com>
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
	ilia.lin@kernel.org, rafael@kernel.org,
	zhongqiu.han@oss.qualcomm.com, ulfh@kernel.org, lgirdwood@gmail.com,
	broonie@kernel.org, devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [PATCH v2 3/6] cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
Message-ID: <ayt6ITnkqgUsJtr0@vireshk-B250M-D3H>
References: <20261222191825.1086039-1-robimarko@gmail.com>
 <20261222191825.1086039-4-robimarko@gmail.com>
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
In-Reply-To: <20261222191825.1086039-4-robimarko@gmail.com>

On 22-12-26, 20:17, Robert Marko wrote:
> Attach the CPR power domain while setting up the IPQ8074 CPU OPP
> configuration. The existing SoC ID filter keeps AC and HK frequencies
> separate while both speed grades receive CPR voltage control.
> 
> Signed-off-by: Robert Marko <robimarko@gmail.com>
> ---
>  drivers/cpufreq/qcom-cpufreq-nvmem.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/cpufreq/qcom-cpufreq-nvmem.c b/drivers/cpufreq/qcom-cpufreq-nvmem.c
> index 3f933a434526..74abb3f47081 100644
> --- a/drivers/cpufreq/qcom-cpufreq-nvmem.c
> +++ b/drivers/cpufreq/qcom-cpufreq-nvmem.c
> @@ -471,6 +471,8 @@ static const struct qcom_cpufreq_match_data match_data_ipq8064 = {
>  
>  static const struct qcom_cpufreq_match_data match_data_ipq8074 = {
>  	.get_version = qcom_cpufreq_ipq8074_name_version,
> +	.pd_names = (const char *[]) { "cpr" },
> +	.num_pd_names = 1,
>  };
>  
>  static void qcom_cpufreq_suspend_pd_devs(struct qcom_cpufreq_drv *drv, unsigned int cpu)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
