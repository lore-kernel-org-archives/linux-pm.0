Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324499;
	b=Bkibb2oLIARS64V5kqHkqGI0B5Qj7x1LiW5GsGvE0OinhGO3DLeWv0MLqIQQ8QELgpj8
	 UlT1rGrDEZYkzoLxKxynZvEvizharZLcZCAXeWypsNIXj8L8YRPy9bHZI7iJRexMAWj+L
	 rrmLdyfpAsi4zkLz5AOuCNDO7bgEv0eLnoVaxobwced41H6wt4aVrnNgRUn3GARUq9iCp
	 GvRWjNXcAvyyDtm9SkAYbF0SEN3dST9Vaiy+zvO6BdWl/4bHnDmkgeAs1nBTD7SsFUkMi
	 QRPaf2cLTXFSCcKSdayrWbsX2clxWEXnQe+/Kn1dgnc/R6a1eOxFC5iXC+phNe29uWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324499;
	h=DMARC-Filter:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Originating-IP:X-ClientProxiedBy;
	bh=Prn7xP2660arUxQca8s1XZaZdcmDf/ZlHGR4sP0Vxak=;
	b=vRHUe0UFLpX+NO0DVHADmwZKR87Cg5N4w3RoA5aF+8GYrUiTTM9ajvwrHl3Z9ofg1zfs
	 3c130xvy4HX7NPmDsMxgulAXhlQnpMr7WgE18BsfqYBsRazDq5zkZ5JkaFToTNh2I0YzD
	 cQA7p0DGDgmRyN80dcgLYHzY7ccforaG8VfLRq5Suj3eq3haI7OBgHyU1G/HYc5xH05lE
	 41lTdI3bR2v//CcT6GlJoJwu+e0/lbIK5n1GQITrXhY+qa4hDyHfHfU216S8zMuY4lq5p
	 auFvjeW7PioFvnPC8QrX6vFXQcZGcUNbtPUPxzQmzAUVRCqMqZ2Hr3JQmJpOjSlnVIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hisilicon.com;
	spf=pass smtp.mailfrom=hisilicon.com;
	arc=none smtp.remote-ip=113.46.200.226
Received: from canpmsgout11.his.huawei.com (canpmsgout11.his.huawei.com [113.46.200.226])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B0C606A322
	for <linux-pm@vger.kernel.org>; Tue, 15 Dec 2026 08:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3B0C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hisilicon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hisilicon.com
Received: from mail.maildlp.com (unknown [172.19.163.15])
	by canpmsgout11.his.huawei.com (SkyGuard) with ESMTPS id 4jpVyc3vwSzKm9J;
	Tue, 15 Dec 2026 16:46:32 +0800 (CST)
Received: from dggpemr200009.china.huawei.com (unknown [7.185.36.18])
	by mail.maildlp.com (Postfix) with ESMTPS id A5FBD40586;
	Tue, 15 Dec 2026 16:48:05 +0800 (CST)
Received: from whupemq100014.china.huawei.com (7.152.185.23) by
 dggpemr200009.china.huawei.com (7.185.36.18) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 15 Dec 2026 16:48:05 +0800
Received: from [10.67.121.58] (10.67.121.58) by whupemq100014.china.huawei.com
 (7.152.185.23) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Tue, 15 Dec
 2026 16:48:03 +0800
Message-ID: <88977119-2180-471c-8ab4-4c23fe900db4@hisilicon.com>
Date: Tue, 15 Dec 2026 16:48:03 +0800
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
Subject: Re: [PATCH v4 1/4] devfreq: Use mutex guard in governor_store()
To: <chanwoo@kernel.org>, <cw00.choi@samsung.com>, <myungjoo.ham@samsung.com>,
	<kyungmin.park@samsung.com>, <linux-pm@vger.kernel.org>,
	<linux-arm-kernel@lists.infradead.org>
CC: <linuxarm@huawei.com>, <tianyaxiong@kylinos.cn>,
	<zhenglifeng1@huawei.com>, <zhangpengjie2@huawei.com>,
	<lihuisong@huawei.com>, <prime.zeng@hisilicon.com>
References: <20260729102348.3857779-1-zhanjie9@hisilicon.com>
 <20260729102348.3857779-2-zhanjie9@hisilicon.com>
 <e1298d8c-7b10-4552-9c6a-9418e8e26329@gmail.com>
Content-Language: en-US
From: Jie Zhan <zhanjie9@hisilicon.com>
In-Reply-To: <e1298d8c-7b10-4552-9c6a-9418e8e26329@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 whupemq100014.china.huawei.com (7.152.185.23)



On 11/16/2026 6:27 AM, Chanwoo Choi wrote:
> On 7/29/2026 7:23 PM, Jie Zhan wrote:
>> Use mutex guard in governor_store() so as to simplify the locking logic.
>>
>> No functional impact intended.
>>
>> Reviewed-by: Yaxiong Tian <tianyaxiong@kylinos.cn>
>> Signed-off-by: Jie Zhan <zhanjie9@hisilicon.com>
>> ---
>>  drivers/devfreq/devfreq.c | 38 ++++++++++++++++----------------------
>>  1 file changed, 16 insertions(+), 22 deletions(-)
>>
>> diff --git a/drivers/devfreq/devfreq.c b/drivers/devfreq/devfreq.c
>> index f08fc6966eae..7a70dd051644 100644
>> --- a/drivers/devfreq/devfreq.c
>> +++ b/drivers/devfreq/devfreq.c
>> @@ -1394,23 +1394,20 @@ static ssize_t governor_store(struct device *dev, struct device_attribute *attr,
>>  	if (ret != 1)
>>  		return -EINVAL;
>>  
>> -	mutex_lock(&devfreq_list_lock);
>> +	guard(mutex)(&devfreq_list_lock);
>>  	governor = try_then_request_governor(str_governor);
>> -	if (IS_ERR(governor)) {
>> -		ret = PTR_ERR(governor);
>> -		goto out;
>> -	}
>> +	if (IS_ERR(governor))
>> +		return PTR_ERR(governor);
>> +
>>  	if (!df->governor)
>>  		goto start_new_governor;
>>  
>> -	if (df->governor == governor) {
>> -		ret = 0;
>> -		goto out;
>> -	} else if (IS_SUPPORTED_FLAG(df->governor->flags, IMMUTABLE)
>> -		|| IS_SUPPORTED_FLAG(governor->flags, IMMUTABLE)) {
>> -		ret = -EINVAL;
>> -		goto out;
>> -	}
>> +	if (df->governor == governor)
>> +		return count;
>> +
>> +	if (IS_SUPPORTED_FLAG(df->governor->flags, IMMUTABLE) ||
>> +	    IS_SUPPORTED_FLAG(governor->flags, IMMUTABLE))
>> +		return -EINVAL;
>>  
>>  	/*
>>  	 * Stop the current governor and remove the specific sysfs files
>> @@ -1420,7 +1417,7 @@ static ssize_t governor_store(struct device *dev, struct device_attribute *attr,
>>  	if (ret) {
>>  		dev_warn(dev, "%s: Governor %s not stopped(%d)\n",
>>  			 __func__, df->governor->name, ret);
>> -		goto out;
>> +		return ret;
>>  	}
>>  
>>  start_new_governor:
>> @@ -1438,7 +1435,7 @@ static ssize_t governor_store(struct device *dev, struct device_attribute *attr,
>>  		/* Restore previous governor */
>>  		df->governor = prev_governor;
>>  		if (!df->governor)
>> -			goto out;
>> +			return ret;
>>  
>>  		ret = df->governor->event_handler(df, DEVFREQ_GOV_START, NULL);
>>  		if (ret) {
>> @@ -1446,7 +1443,7 @@ static ssize_t governor_store(struct device *dev, struct device_attribute *attr,
>>  				"%s: reverting to Governor %s failed (%d)\n",
>>  				__func__, prev_governor->name, ret);
>>  			df->governor = NULL;
>> -			goto out;
>> +			return ret;
>>  		}
>>  	}
>>  
>> @@ -1455,13 +1452,10 @@ static ssize_t governor_store(struct device *dev, struct device_attribute *attr,
>>  	 * the new governor, restore the sysfs files of previous governor.
>>  	 */
>>  	ret = sysfs_update_group(&df->dev.kobj, &gov_attr_group);
>> +	if (ret)
>> +		return ret;
>>  
>> -out:
>> -	mutex_unlock(&devfreq_list_lock);
>> -
>> -	if (!ret)
>> -		ret = count;
>> -	return ret;
>> +	return count;
>>  }
>>  static DEVICE_ATTR_RW(governor);
>>  
> 
> Hi,
> 
> include/linux/cleanup.h includes the following comment
> "148  * Lastly, given that the benefit of cleanup helpers is removal of
> 149  * "goto", and that the "goto" statement can jump between scopes, the
> 150  * expectation is that usage of "goto" and cleanup helpers is never
> 151  * mixed in the same function. I.e. for a given routine, convert all
> 152  * resources that need a "goto" cleanup to scope-based cleanup, or
> 153  * convert none of them.
> "
> 
> A Patch should be atomic. This patch still uses both guard and goto.
> even if you removed goto on patch3.
> 
Yeah I'm aware of the guidance in cleanup.h.
Removing 'goto start_new_governor' would be a bit unrelated to what this
patch does, so that was not included.

v5 will take care of it.

Jie
