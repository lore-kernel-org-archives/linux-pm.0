Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394108;
	b=AWpYwbPn0NcrdMsb0eIsJEQACoUoC/FMYpSajd0mNldNDUErmBzdKnM/K4BMvIPsL6Ur
	 30LuwFejst4OECi/7tfOeWNlvjF6xkAJAT9/TM+yW+75aFowBsf/PXL0Qo6ynrIoPX1rD
	 SEfyhqGAmvdOX9zKvfeP+hIptEW6bxhx+5hsctokYFy/yxS7ZFLeENCJDQxJVB/9KKRIh
	 w4UGTQDOklXSQwyaHzaNLk8BAbsM60fvhPtsKcG2ILMS/wIx7A2UD4otxm+v4CQqnT0yv
	 pY2Hxz0CHl9HgV/90JBCLqPmIwHoePthVIUBZFHp/HIpGE4h7LxX5e7jBAc07GJB49A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394108;
	h=DMARC-Filter:Received:DKIM-Signature:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To:X-MBO-RS-ID:X-MBO-RS-META;
	bh=UHqpv6sHnn8ZTB9L8eN7FlA/oQ7NnZAJ+hKeBa6x12E=;
	b=G8wDs0zVwjzC8qpK/Fry3lf8LpcjU37poxAuvwLLVomALjongNlIqObXXj5WkFls5Msx
	 W+k9G59idBIoJYdfhAA4njkHNDLO/porKFRfQcXEBh6xIvx4Bpc9+9Zt7doje5WrNAl6r
	 9Cun9WnydAncLPhdIThfFipD13CSNwU+QM2PzqjqdCA2LvlCMju1ufHBITYy7W0cis2b8
	 8WhhLsEIqWp9Rajvr6QCWHX+KMGu7JSk91znfUmJmrqtlFlrOk6r2SlUGTAiyeB1sXP3N
	 LWXhjejRqXz00Khp7R+F1hISPAI6xfbh7LZF+dvEjVOqzXGDvI8U+CVIzX06vUIx7Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="VE/sqJBR";
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00AD3606A336
	for <linux-pm@vger.kernel.org>; Wed, 16 Dec 2026 04:08:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00AD3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=VE/sqJBR
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jq0lB6WnvzMlw0;
	Wed, 16 Dec 2026 05:08:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797394102;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UHqpv6sHnn8ZTB9L8eN7FlA/oQ7NnZAJ+hKeBa6x12E=;
	b=VE/sqJBRV+XdbEuXKN91K0sBEAtgQncS9WE7SMhqCs1Fe9kPTYSeXJt+ZSYv7GR8XpsV9U
	lRdBS+3fY6gcaNbSn/NB1Lv6rWSmkeevV1bxRwG2idEU6yLNmRvKfQNz+QCC2PPWL0Liuj
	ko1lhnBrVaV8z/cgHG6JIJsfh1jIq2VnEB2Y0sjNoVJNSUJVzeXqAZEP12U3MFOpqeTCQ6
	cPZ7OEgjQMuvJSfIWhFhR6CADkVlW6uXWn7J2j5yz08Wb1ziezD1dUM/xaM0Yqp65FBjtF
	4WXHr/4qVDcpgtMmaiQRq10EpPLmq1DRE2hDMucY+/Tq+yoD0Uws14IP8W/xpw==
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 12:08:11 +0800
Message-Id: <DNLV12IRAWKF.37FCV2ALIY6K6@mailbox.org>
Cc: "Viresh Kumar" <vireshk@kernel.org>, "Nishanth Menon" <nm@ti.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
 "Viresh Kumar" <viresh.kumar@linaro.org>, "Troy Mitchell"
 <troy.mitchell@linux.spacemit.com>, "Aurelien Jarno"
 <aurelien@aurel32.net>, <linux-pm@vger.kernel.org>,
 <linux-riscv@lists.infradead.org>, <spacemit@lists.linux.dev>
Subject: Re: [PATCH 2/3] cpufreq: dt: Support initial OPP synchronization
From: "Shuwei Wu" <shuwei.wu@mailbox.org>
To: "Yixun Lan" <dlan@kernel.org>, "Shuwei Wu" <shuwei.wu@mailbox.org>
X-Mailer: aerc 0.21.0
References: <20261215-k1-cpufreq-fix-v7-4-rc6-v1-0-a0a03cd70564@mailbox.org>
 <20261215-k1-cpufreq-fix-v7-4-rc6-v1-2-a0a03cd70564@mailbox.org>
 <20261215221310-GKD253862@kernel.org>
In-Reply-To: <20261215221310-GKD253862@kernel.org>
X-MBO-RS-ID: 25e96ea2c16beb06857
X-MBO-RS-META: jqwcsjxdoqx6q5ziqxjyowkixq3papsq

Hi Yixun,

Thanks for the feedback.

On Wed Dec 16, 2026 at 6:13 AM CST, Yixun Lan wrote:
> Hi Shuwei,
>
> On 20:24 Tue 15 Dec     , Shuwei Wu wrote:
>> Add a sync_initial_opp flag for platforms where multiple policies
>
> I'm just wondering if introducing the flag is really necessary?

As Viresh suggested earlier [1], I use the flag simply limited the
change to K1, the only platform where multiple policies share
a regulator.

[1] https://lore.kernel.org/spacemit/20261205195637.GA35858@air/T/#t

> If possible to do the sync on condition of a) multiple policies +
> b) with shared regulator (probably doesn't hurt? even is false)

Syncing the initials OPPs on all platforms might be harmless, but it's
unnecessary on other platforms and could have unintend side effects.

Dropping the flag is also an option.
For example, we could add an OPP API to check whether two policies
share a regulator, and use dev_pm_opp_sync to register their initial
voltage constraints.

>
> BTW, if the flag is still needed, suggest name to 'need_sync_initial_opp'
> which more readable for the goal..
>
>> share a regulator. When set, apply each policy's initial OPP before
>> calling cpufreq_register_driver().
>>=20
>> Signed-off-by: Shuwei Wu <shuwei.wu@mailbox.org>
>> ---
>>  drivers/cpufreq/cpufreq-dt.c | 13 +++++++++++++
>>  drivers/cpufreq/cpufreq-dt.h |  1 +
>>  2 files changed, 14 insertions(+)
>>=20
>> diff --git a/drivers/cpufreq/cpufreq-dt.c b/drivers/cpufreq/cpufreq-dt.c
>> index eb15650f99bf..f4a861bc88dd 100644
>> --- a/drivers/cpufreq/cpufreq-dt.c
>> +++ b/drivers/cpufreq/cpufreq-dt.c
>> @@ -280,6 +280,7 @@ static void dt_cpufreq_release(void)
>>  static int dt_cpufreq_probe(struct platform_device *pdev)
>>  {
>>  	struct cpufreq_dt_platform_data *data =3D dev_get_platdata(&pdev->dev)=
;
>> +	struct private_data *priv;
>>  	int ret, cpu;
>> =20
>>  	/* Request resources early so we can return in case of -EPROBE_DEFER *=
/
>> @@ -293,6 +294,18 @@ static int dt_cpufreq_probe(struct platform_device =
*pdev)
>>  		if (data->have_governor_per_policy)
>>  			dt_cpufreq_driver.flags |=3D CPUFREQ_HAVE_GOVERNOR_PER_POLICY;
>> =20
> ..
>> +		if (data->sync_initial_opp) {
> see above, can drop this 'if'? which mean no need to add compatible data
>
>> +			list_for_each_entry(priv, &priv_list, node) {
>> +				ret =3D dev_pm_opp_sync(priv->cpu_dev);
>> +				if (ret) {
>> +					dev_err(priv->cpu_dev,
>> +						"failed to sync initial OPP: %d\n",
>> +						ret);
>> +					goto err;
>> +				}
>> +			}
>> +		}
>> +
>>  		dt_cpufreq_driver.resume =3D data->resume;
>>  		if (data->suspend)
>>  			dt_cpufreq_driver.suspend =3D data->suspend;
>> diff --git a/drivers/cpufreq/cpufreq-dt.h b/drivers/cpufreq/cpufreq-dt.h
>> index fc1889aeb4f1..e926298520fa 100644
>> --- a/drivers/cpufreq/cpufreq-dt.h
>> +++ b/drivers/cpufreq/cpufreq-dt.h
>> @@ -13,6 +13,7 @@ struct cpufreq_policy;
>> =20
>>  struct cpufreq_dt_platform_data {
>>  	bool have_governor_per_policy;
>> +	bool sync_initial_opp;
>> =20
>>  	unsigned int	(*get_intermediate)(struct cpufreq_policy *policy,
>>  					    unsigned int index);
>>=20
>> --=20
>> 2.55.0
>>=20
>>=20

--=20
Best regards,
Shuwei Wu
