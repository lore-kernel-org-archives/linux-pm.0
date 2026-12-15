Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326514;
	b=iAjOoE6FJ+gBzAsQQPVK9lSe0vbuuua2DdO8ssbFXMY0p39GX75RSOMyCVbgJUjKja6q
	 JFclE7uhbytyd7vSRmgvzCANx9xOyOfPJyeHroASPQ8OoSjwWr3lf7Pd3ptb79ggEHaqb
	 JU8zwXVb/9XK6NYHed3VRxrK3D9I/mfSf8lhOotRmwCa1J6a00QaKxZE1bThh8EU7pGKH
	 /mCNmya9FUMz3RPJiLzB2hFhNqlDGR19v7WVkXZcqN7pvTnCs0YTQMLUAsoJUKvqvWoF7
	 kq+DX3k20V3HTyGk/BgPxUQI/p1CcaBdE1V+pExWGlSxkNN1G9tFAatLj0xWxOtcKBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326514;
	h=DMARC-Filter:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=jb6jT7P0fJkomYOOhSQPE9qtT4/0zTCvxWzWpO+qdZY=;
	b=QU7ytSpV6PeDv70M7JezToiYpbOxYQ0jEJ11mzRTmWahw3XXad+PA3HSU4rcKO8ewIao
	 cWynocIKlU1fiJ0J7YZQgpRH4KyR+qUWzdCYNpJyC4M3BTb6hyGhzYPE9eB7ysx3VRf7n
	 Dn8JDnzLHmuzY3ZWGtoaKylsua+LYMVB1bgsaVjjHVsoFj4PZMyebMHi82MPwT5ERybG6
	 ++SH8TOsbjw5la0scBhLvkinl28TL7V87Wq2FcCXd/NO1qK7xC2I3g/Xp7YSX7IJNKvL2
	 8v6+9G+QmBP3skc4up0Au4dcw1hrfZoDcY0k/fJRwlA1hKr+OUSZGRK9bsRXSQN2gFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hisilicon.com;
	spf=pass smtp.mailfrom=hisilicon.com;
	arc=none smtp.remote-ip=113.46.200.227
Received: from canpmsgout12.his.huawei.com (canpmsgout12.his.huawei.com [113.46.200.227])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 697D8606A31D
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 09:21:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 697D8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hisilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hisilicon.com
Received: from mail.maildlp.com (unknown [172.19.163.127])
	by canpmsgout12.his.huawei.com (SkyGuard) with ESMTPS id 4jpWjH1Bm1znTV5;
	Tue, 15 Dec 2026 17:20:03 +0800 (CST)
Received: from dggpemr500002.china.huawei.com (unknown [7.185.36.170])
	by mail.maildlp.com (Postfix) with ESMTPS id 7CAFA40561;
	Tue, 15 Dec 2026 17:21:43 +0800 (CST)
Received: from whupemq100014.china.huawei.com (7.152.185.23) by
 dggpemr500002.china.huawei.com (7.185.36.170) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 17:21:43 +0800
Received: from [10.67.121.58] (10.67.121.58) by whupemq100014.china.huawei.com
 (7.152.185.23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 17:21:41 +0800
Message-ID: <9b9ffe08-b2e1-4da2-ad92-d4be23744965@hisilicon.com>
Date: Tue, 15 Dec 2026 17:21:40 +0800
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
Subject: Re: [PATCH v4 3/4] devfreq: Factor out devfreq_set_governor()
To: <chanwoo@kernel.org>, <cw00.choi@samsung.com>, <myungjoo.ham@samsung.com>,
	<kyungmin.park@samsung.com>, <linux-pm@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>
CC: <linuxarm@huawei.com>, <tianyaxiong@kylinos.cn>,
	<zhenglifeng1@huawei.com>, <zhangpengjie2@huawei.com>,
	<lihuisong@huawei.com>, <prime.zeng@hisilicon.com>
References: <20260729102348.3857779-1-zhanjie9@hisilicon.com>
 <20260729102348.3857779-4-zhanjie9@hisilicon.com>
 <4794724e-456e-4efc-b5e7-536c8afad0fd@gmail.com>
Content-Language: en-US
From: Jie Zhan <zhanjie9@hisilicon.com>
In-Reply-To: <4794724e-456e-4efc-b5e7-536c8afad0fd@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 whupemq100014.china.huawei.com (7.152.185.23)



On 11/16/2026 6:36 AM, Chanwoo Choi wrote:
> On 7/29/2026 7:23 PM, Jie Zhan wrote:
>> governor_store() and devfreq_add_device() contain similar logic for setting
>> a governor when devfreq->governor is NULL.  Merge this into a common
>> function, devfreq_set_governor(), to reduce code duplication and unify the
>> entry of setting governors.
>>
>> This also prepares for further changes that get / put a module refcount of
>> the active governor and prevent the governor module from being unloaded
>> while it's in use.
>>
>> Signed-off-by: Jie Zhan <zhanjie9@hisilicon.com>
>> ---
>>  drivers/devfreq/devfreq.c | 128 ++++++++++++++++++++------------------
>>  1 file changed, 67 insertions(+), 61 deletions(-)
>>
>> diff --git a/drivers/devfreq/devfreq.c b/drivers/devfreq/devfreq.c
>> index 53c40d795a13..959f0b08ed36 100644
>> --- a/drivers/devfreq/devfreq.c
>> +++ b/drivers/devfreq/devfreq.c
>> @@ -318,6 +318,70 @@ static struct devfreq_governor *try_then_request_governor(const char *name)
>>  	return governor;
>>  }
>>  
>> +static int devfreq_set_governor(struct devfreq *df,
>> +				const struct devfreq_governor *new_gov)
>> +{
>> +	const struct devfreq_governor *old_gov;
>> +	struct device *dev;
>> +	int ret;
>> +
>> +	lockdep_assert_held(&devfreq_list_lock);
>> +
>> +	old_gov = df->governor;
>> +	dev = &df->dev;
>> +
>> +	if (old_gov) {
>> +		if (old_gov == new_gov)
>> +			return 0;
>> +
>> +		if (IS_SUPPORTED_FLAG(old_gov->flags, IMMUTABLE) ||
>> +		    IS_SUPPORTED_FLAG(new_gov->flags, IMMUTABLE))
>> +			return -EINVAL;
>> +
>> +		/* Stop the current governor */
>> +		ret = df->governor->event_handler(df, DEVFREQ_GOV_STOP, NULL);
>> +		if (ret) {
>> +			dev_warn(dev, "%s: Governor %s not stopped(%d)\n",
>> +				 __func__, df->governor->name, ret);
>> +			return ret;
>> +		}
>> +	}
>> +
>> +	/* Start the new governor */
>> +	df->governor = new_gov;
>> +	ret = df->governor->event_handler(df, DEVFREQ_GOV_START, NULL);
>> +	if (ret) {
>> +		dev_warn(dev, "%s: Governor %s not started(%d)\n",
>> +			 __func__, df->governor->name, ret);
>> +
>> +		/* Restore previous governor */
>> +		df->governor = old_gov;
>> +		if (!df->governor)
>> +			return ret;
>> +
>> +		ret = df->governor->event_handler(df, DEVFREQ_GOV_START, NULL);
>> +		if (ret) {
>> +			dev_err(dev, "%s: restore Governor %s failed (%d)\n",
>> +				__func__, df->governor->name, ret);
>> +			df->governor = NULL;
>> +			return ret;
>> +		}
>> +
>> +		ret = sysfs_update_group(&df->dev.kobj, &gov_attr_group);
>> +		if (ret)
>> +			dev_warn(dev, "sysfs update failed (%d)\n", ret);
>> +
>> +		/*
>> +		 * Old governor restored successfully, but the new governor
>> +		 * failed to start.  Return a distinct error so the caller is
>> +		 * not misled into thinking the switch succeeded.
>> +		 */
>> +		return -EAGAIN;
>> +	}
>> +
>> +	return sysfs_update_group(&df->dev.kobj, &gov_attr_group);
>> +}
>> +
>>  static int devfreq_notify_transition(struct devfreq *devfreq,
>>  		struct devfreq_freqs *freqs, unsigned int state)
>>  {
>> @@ -942,9 +1006,7 @@ struct devfreq *devfreq_add_device(struct device *dev,
>>  		goto err_init;
>>  	}
>>  
>> -	devfreq->governor = governor;
>> -	err = devfreq->governor->event_handler(devfreq, DEVFREQ_GOV_START,
>> -						NULL);
>> +	err = devfreq_set_governor(devfreq, governor);
>>  	if (err) {
>>  		dev_err_probe(dev, err,
>>  			"%s: Unable to start governor for the device\n",
>> @@ -952,10 +1014,6 @@ struct devfreq *devfreq_add_device(struct device *dev,
>>  		goto err_init;
>>  	}
>>  
>> -	err = sysfs_update_group(&devfreq->dev.kobj, &gov_attr_group);
>> -	if (err)
>> -		goto err_init;
>> -
>>  	list_add(&devfreq->node, &devfreq_list);
>>  
>>  	mutex_unlock(&devfreq_list_lock);
>> @@ -1380,7 +1438,7 @@ static ssize_t governor_store(struct device *dev, struct device_attribute *attr,
>>  	struct devfreq *df = to_devfreq(dev);
>>  	int ret;
>>  	char str_governor[DEVFREQ_NAME_LEN + 1];
>> -	const struct devfreq_governor *governor, *prev_governor;
>> +	const struct devfreq_governor *governor;
>>  
>>  	ret = sscanf(buf, "%" __stringify(DEVFREQ_NAME_LEN) "s", str_governor);
>>  	if (ret != 1)
>> @@ -1391,59 +1449,7 @@ static ssize_t governor_store(struct device *dev, struct device_attribute *attr,
>>  	if (IS_ERR(governor))
>>  		return PTR_ERR(governor);
>>  
>> -	if (!df->governor)
>> -		goto start_new_governor;
>> -
>> -	if (df->governor == governor)
>> -		return count;
>> -
>> -	if (IS_SUPPORTED_FLAG(df->governor->flags, IMMUTABLE) ||
>> -	    IS_SUPPORTED_FLAG(governor->flags, IMMUTABLE))
>> -		return -EINVAL;
>> -
>> -	/*
>> -	 * Stop the current governor and remove the specific sysfs files
>> -	 * which depend on current governor.
>> -	 */
>> -	ret = df->governor->event_handler(df, DEVFREQ_GOV_STOP, NULL);
>> -	if (ret) {
>> -		dev_warn(dev, "%s: Governor %s not stopped(%d)\n",
>> -			 __func__, df->governor->name, ret);
>> -		return ret;
>> -	}
>> -
>> -start_new_governor:
>> -	/*
>> -	 * Start the new governor and create the specific sysfs files
>> -	 * which depend on the new governor.
>> -	 */
>> -	prev_governor = df->governor;
>> -	df->governor = governor;
>> -	ret = df->governor->event_handler(df, DEVFREQ_GOV_START, NULL);
>> -	if (ret) {
>> -		dev_warn(dev, "%s: Governor %s not started(%d)\n",
>> -			 __func__, df->governor->name, ret);
>> -
>> -		/* Restore previous governor */
>> -		df->governor = prev_governor;
>> -		if (!df->governor)
>> -			return ret;
>> -
>> -		ret = df->governor->event_handler(df, DEVFREQ_GOV_START, NULL);
>> -		if (ret) {
>> -			dev_err(dev,
>> -				"%s: reverting to Governor %s failed (%d)\n",
>> -				__func__, prev_governor->name, ret);
>> -			df->governor = NULL;
>> -			return ret;
>> -		}
>> -	}
>> -
>> -	/*
>> -	 * Create the sysfs files for the new governor. But if failed to start
>> -	 * the new governor, restore the sysfs files of previous governor.
>> -	 */
>> -	ret = sysfs_update_group(&df->dev.kobj, &gov_attr_group);
>> +	ret = devfreq_set_governor(df, governor);
>>  	if (ret)
>>  		return ret;
>>  
> 
> Actually, I didn't want to merge it becaus there are fully test for all governor
> and various case to switch governor(stop/start/switch). It makes the problem.
> Also, there is an AI report indicating that this patch has a problem related to passive govenor.
What's the AI reported issue exactly?
Devfreq doesn't support switching bewteen the passive governor and others.
> 
> We must guarantee the safe operation without any side-effect.
> Don't update devfreq_add_device and better to make the separate function 'start_new_governor'
> and then do next update separately.
> 
devfreq_add_device() and governor_store() share the similar process of
starting a governor.
Probably we may factor out a 'devfreq_start_governor()' for both places,
and leave the 'stop governor' part unchanged in governor_store().

Thanks,
Jie
