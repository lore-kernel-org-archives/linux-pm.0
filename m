Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001507;
	b=dfPp/tBmOYpIPcvVSlsZF3Ek5oqI3+4pJ7omFfc6VqhAEEjZm563Jcyc4gH7+MZ5mzto
	 vr0whAVn7PvX/RhhOJVYTvMshslEhxv5xO7VF1cZnYXGQOewHVbGhb7IeOfaYuqAlm9/o
	 KGzloLlEdsh4V3PimsJFq44KnXahxZst/Eaflt6mfVzSKyXMmJdxWa9n5XxASAkSsklof
	 XjPJo2wyIfuhulOehVbhGezm3I6q9+uQu5TkaYq7yfwoZ/0geuY0ak0hyIUYa+V990o9p
	 lUhg4V6zgLDQlj8Pg2dP5CMDEw2anGBF6xWVAZmpI6AKWWe2hl9vt6ZK9jtGEtRNDLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Reply-To:Subject:To:Cc:
	 References:Content-Language:Autocrypt:Organization:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Hv4uSe7W5/J1IrIQLVvGc52RWjQxzoor3ThEH1UlZcc=;
	b=xUXbzucqJs/PwkYsoH06V9OXoAVMvR9bEOgxJYYT5nJjyFhwo5o9oSi5tyUTMtddbnLt
	 YHKQn897H0sul0LsvoHy5XCsAxyL1X//mLB+FZXCeo1Afse07353kv/LpncXTcQ7lraWv
	 XUXNvzVi8iNAoSq07vfRSQBKn2qv/vMrR9BNCAOsm9eCZyZ8X1cMTwtIRdp4J84s3YQZ0
	 EqQwRgpLxwlROQQN+hAwq5ZmrZEyz/SzzF0rn3fATZahSsNWD11cUTcMa5E9zTzCLT2Ud
	 VhiPLa4RPERGuN4TN0Kjq3iUk95bl66FmYg6qgHtlk+uJF/WWWfP1N9qZl77A0oNXtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=enyyuufx;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1A4B606A31A
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 15:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1A4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=enyyuufx
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so5826425e9.1
        for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 07:05:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797001504; x=1797606304; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hv4uSe7W5/J1IrIQLVvGc52RWjQxzoor3ThEH1UlZcc=;
        b=enyyuufxWzj3R1v/k9lJAQ/oJKOkkyfK5tU41s/CZ4+I7I1b+7yvwDPYy3yBi2+vib
         Iux0r3HwQpstHHN3ItNz35gOt0da/711ZawRcx8GiAKuklJah8rHbFoHXe9pshg4uvev
         6YcPnGes7ZJIIGul+BU3QGUe6HgN1vwO4ZGGb8kWlH9/9G0B0EY+C0tCsQFwZask+BjZ
         C0wUwZq7e69GEmsP/1WXYxQMQkrjDqNTgNk/A5bsnlNtnbLWwWLooKv0im7wsTX7igW9
         yoDW2aS1zck1YQefb6KOZUh64xD9D0mQU+yd32jnv3mta2x1ZPWV87xsEeR9Uu4ff2Px
         Bf9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001504; x=1797606304;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hv4uSe7W5/J1IrIQLVvGc52RWjQxzoor3ThEH1UlZcc=;
        b=LZaoE/MSs7S+ijCpjPP+rhEom9Y3TCNeBqBCiEocv67Hp/v0m1zRSnK+1QnxRx39fp
         XpjPqZQot5rNQDlyv0LFl7ion0zvpxU2oQsCsxC9S7sUzFr5MUdqO+XZd88VOBii1sz/
         3sYsSK70BbZ8UeLAeZ858tJ77IPF6tsdn+drkwO6EmVt4F4Q7ZO08RAoe7ylLOUGp7r8
         vmZXA8lyYO1Pe/49NvYerhl/e7RSvZEjoS3hX8MFHuCwhATdOV6RY3dtzkU5xmtOU+Io
         uNcvLm6QoXhxuIeqQkNTJKNbhqlGhU4XHY0gmlhB8sGK5tIgl8xlfT9/3qpjcmMZKO94
         mJ2A==
X-Forwarded-Encrypted: i=1; AL+hErG8viPfoLoobTdFf72DUNPJxUfwEY7l6575ohoMUpzwPqtK+5jiWYA/wvb4fsBUJSETGaYBNN0YoA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8Nz95lbYFctAUc6N6eNQu20/DcBV5py0bdodjypOzVcb9cbMks
	wOi95CzpexxFzq4OkWj/p32TX00seOfBhLPQnPgozy1eliByKw8enSk6tRZkusBOaB8=
X-Gm-Gg: AZFdTZf1P4Zyek8z3OZRupiYwkVShj6pbPmpb6ldfXCzk66WS8XGNHtsU56waHII2j9
	i1gmpOjdDP+BR4OspgpJdOeiTO7EvU+dk9+lT5S14thA3oKEKa/UUL2gFDGwMOw1Rb6XpfSOAEk
	JSB8zKYK5moLD8RJwd4NtXONTRv8YEh1TUt4zj//o4zpND2yUBUqiiz6kzJ8pY/CrXb/audVB3R
	Ru5a2wsPcnwdt4wKl67idwKkQtK2L+z9oMnotbB6QeiuJH98Bf2bMBuFgRZz8SzKBO03MlV/8Gj
	gUYUerI0XiAcq+NiVoiLLu4pT0bbfeUnAuwyWzluYcC4O5F7x+D3FzRvLru2a678+s6in5heO4N
	Z5WBd2YPDQyJ189WNRgwl9pvDUB729nP5Z0H/Ue2lXjx+mUiGuZ+BSOAzakfhKym1D9i4nlTYEa
	hGENjf+X7TRjuxlUSyh85t6LEjdlk7wGCi7aBzRM2ROzjZmwLidUqo2t5uZSXZd3VwnsN8pMIB7
	ONpfR+W/dPCNBdSOo98HPMP9IycIKhM45/JE+JGqwOzso0T83Rl3z6+zioScOBdf5XVAq58qQKi
	nWBgAenLn0bHzUHCs2XVWnOpQ7MroO2Re6OyPWfGw4nRSfVVAKAYIMjPSE6mx/b0wPEoUzQZctF
	xyb9VlySfix17segQ/Dn+OZM4UR0=
X-Received: by 2002:a05:600c:670e:b0:4bb:c507:3d74 with SMTP id 5b1f17b1804b1-4bc27a3fcc4mr55637985e9.30.1797001504130;
        Fri, 11 Dec 2026 07:05:04 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:1642:30f4:8fc:e2d2? ([2a01:e0a:106d:1080:1642:30f4:8fc:e2d2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4b80e4sm53044615e9.12.2026.12.11.07.05.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:05:03 -0800 (PST)
Message-ID: <66df53ae-469f-412c-bec8-29652ec65eca@linaro.org>
Date: Fri, 11 Dec 2026 16:05:02 +0100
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
From: Neil Armstrong <neil.armstrong@linaro.org>
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v6 07/13] pmdomain: amlogic: meson-ee-pwrc: power up
 memories for boot-enabled domains
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>, linux-kernel-dev@aliel.fr
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org,
 dri-devel@lists.freedesktop.org, linux-pm@vger.kernel.org
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr>
 <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
 <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/11/26 15:36, Ulf Hansson wrote:
> On Tue, Dec 1, 2026 at 9:14 PM Ronald Claveau via B4 Relay
> <devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
>>
>> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>>
>> When a power domain is found already powered on at probe time (typically
>> the VPU domain left enabled by the bootloader), the driver registers the
>> genpd in the ON state with GENPD_FLAG_ALWAYS_ON and never calls
>> meson_ee_pwrc_on(). As a result, the memory power-down bits of the domain
>> are not touched.
>>
>> pwrc_ee_is_powered_off() only checks the top-level sleep bit, so a
>> bootloader that enabled the VPU without waking every memory block
>> leaves those memories powered down, and nothing in the genpd framework
>> will wake them since pm_runtime_resume_and_get() is a no-op for an
>> always-on domain.
>>
>> This is a preparatory change: a following patch drops the explicit
>> HHI_MEM_PD_REG0 write from the meson_dw_hdmi driver, which relies on the
>> power domain to power the HDMITX memory.
>>
>> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>
> 
> This looks like a standalone improvement for the pmdomain driver that
> I could pick up for v7.5? Please let me know if you want me to queue
> this.

Yes please queue it, and add my:
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>

Thanks,
Neil

> 
> Kind regards
> Uffe
> 
> 
>> ---
>>   drivers/pmdomain/amlogic/meson-ee-pwrc.c | 19 ++++++++++++++-----
>>   1 file changed, 14 insertions(+), 5 deletions(-)
>>
>> diff --git a/drivers/pmdomain/amlogic/meson-ee-pwrc.c b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
>> index 338f70d77bf0..b3ae5cd7bea8 100644
>> --- a/drivers/pmdomain/amlogic/meson-ee-pwrc.c
>> +++ b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
>> @@ -392,11 +392,21 @@ static int meson_ee_pwrc_off(struct generic_pm_domain *domain)
>>          return 0;
>>   }
>>
>> +static void meson_ee_pwrc_mem_power_up(struct meson_ee_pwrc_domain *dom)
>> +{
>> +       int i;
>> +
>> +       for (i = 0; i < dom->desc.mem_pd_count; i++)
>> +               regmap_update_bits(dom->pwrc->regmap_hhi,
>> +                                  dom->desc.mem_pd[i].reg,
>> +                                  dom->desc.mem_pd[i].mask, 0);
>> +}
>> +
>>   static int meson_ee_pwrc_on(struct generic_pm_domain *domain)
>>   {
>>          struct meson_ee_pwrc_domain *pwrc_domain =
>>                  container_of(domain, struct meson_ee_pwrc_domain, base);
>> -       int i, ret;
>> +       int ret;
>>
>>          if (pwrc_domain->desc.top_pd)
>>                  regmap_update_bits(pwrc_domain->pwrc->regmap_ao,
>> @@ -404,10 +414,7 @@ static int meson_ee_pwrc_on(struct generic_pm_domain *domain)
>>                                     pwrc_domain->desc.top_pd->sleep_mask, 0);
>>          udelay(20);
>>
>> -       for (i = 0 ; i < pwrc_domain->desc.mem_pd_count ; ++i)
>> -               regmap_update_bits(pwrc_domain->pwrc->regmap_hhi,
>> -                                  pwrc_domain->desc.mem_pd[i].reg,
>> -                                  pwrc_domain->desc.mem_pd[i].mask, 0);
>> +       meson_ee_pwrc_mem_power_up(pwrc_domain);
>>
>>          udelay(20);
>>
>> @@ -478,6 +485,8 @@ static int meson_ee_pwrc_init_domain(struct platform_device *pdev,
>>            * prepare/enable counters won't be in sync.
>>            */
>>          if (dom->num_clks && dom->desc.is_powered_off && !dom->desc.is_powered_off(dom)) {
>> +               meson_ee_pwrc_mem_power_up(dom);
>> +
>>                  ret = clk_bulk_prepare_enable(dom->num_clks, dom->clks);
>>                  if (ret)
>>                          return ret;
>>
>> --
>> 2.56.1
>>
>>

