Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035770;
	b=V8Z1UTdgr3oLabv5ftR2PKPoGhGVBLZM8kLJufNixoyYBPmdw02Ry52+SpanRQgshWvt
	 4ytSNCclF9csy1NNHPcb8f8ZEWgjyvQP3urzfi0+u37jm43EQYlIgIBXjkcFrMW/vIqO+
	 hc7D3n8HDPtDFvdwIKn6I9oY05XSgGVspUrkcdfV74hoq3vcL1XLdK2UuTBAXi1iG2AeB
	 z1OoPAWSXomthQPHKNtqC4X1Hes1n18fC72xgqCP3Az4cYzsXLyqXFfPXhXeeTQuvcPrn
	 3Fg3KKBqcQNGR+C7/jvgPA7cj0c6wi6363S10j8uvbJUn+cmTUCVcamEyoKlBYqSHRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035770;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vhQEI4SNVarbRpNrQvPRHx4YYAgSxFAe0umlxPS+K4A=;
	b=J0PZrQlyeffppUyIQKyIFe9n4tEfuq/BV+7GbF/dP+FzORzjLSdhh3Tgjt/OdKkP8gTB
	 iKJtqMWtLbqEuwYDy9u1SITaFHSuBaQPKmmingnnPATUQQ9cXIE4roJL4UiZJcXmcLQZb
	 eTMDr10ShNOq6ufIy9Bw3+kItSFm1nZHHL2vZg8YWDUUrY4U6k4ecz8giq9RsLNVjsR80
	 ebqoEmFT7ga+tQyl6xyBviB6Wgp7+kG0f8iFbA/WfnX6ZqwziJBgNiw5dTTBpqfl4KpqZ
	 2Hgpco/a0jfLURWzVSu+PXM0x4D+ibcmZxO70ZUe8T527DCOhIbBDo0haEW8aUOw0jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=iEyByHCf;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 804E8606A31F;
	Wed, 23 Dec 2026 14:22:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 804E8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=iEyByHCf
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2A79D1477;
	Wed, 23 Dec 2026 06:22:47 -0800 (PST)
Received: from [10.57.4.8] (unknown [10.57.4.8])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6C6013FA21;
	Wed, 23 Dec 2026 06:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1798035769; bh=cmF18Ey0zT8mydf1UR2/wDEbqhVQoNvzDQ2UMHTSmqo=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To:From;
	b=iEyByHCfJlRwzg7HgDaeOLESzkctxl0sgVVjKn4422KhQGvKY/QoFAk2xFQxnqCSY
	 dNNpgTEGk6k0BHXUNTSq9GHMXmN6QNTK1p9Efetz5uq/gx3wyGoPDp57T5p3q/TpAG
	 OR2jIZPcWYNDlcVCdgwy/a6CppnTkZhHf9cWfUXk=
Message-ID: <15405b83-cb61-4e2f-8d61-04774e668b68@arm.com>
Date: Wed, 23 Dec 2026 14:22:43 +0000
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
Subject: Re: [PATCH v5 1/3] cpufreq: fix policy max not returning to non-boost
 freq on boost disable
From: Christian Loehle <christian.loehle@arm.com>
To: Ananthu C V <ananthu.cv@oss.qualcomm.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Pierre Gondois <pierre.gondois@arm.com>, Jie Zhan <zhanjie9@hisilicon.com>,
 Sudeep Holla <sudeep.holla@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
 driver-core@lists.linux.dev, Oleg Keri <okerixx@gmail.com>,
 Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
References: <20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com>
 <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>
 <c4f1c778-3f2e-4b03-b53c-92f8c34407e9@arm.com>
Content-Language: en-US
In-Reply-To: <c4f1c778-3f2e-4b03-b53c-92f8c34407e9@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 14:18, Christian Loehle wrote:
> On 12/18/26 12:38, Ananthu C V wrote:
>> Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
>> max boost is known") introduced a guard for cpuinfo max updates to only
>> increase, to preserve driver-set values above the freq table maximum.
>> Later commit db80ad776cd2 ("cpufreq: Remove driver default policy->min/max
>> init") dropped the 'policy->max = max_freq' assignment from
>> cpufreq_frequency_table_cpuinfo, leaving that one-way-guard to be the only
>> path for cpuinfo max and consequently policy max to be updated, causing
>> both values to be stuck at boost frequency even when boost is disabled.
>>
>> Add a forced update argument to cpufreq_frequency_table_cpuinfo() and
>> use it when changing the software boost state. This allows
>> cpuinfo.max_freq to decrease to the highest non-boost table frequency
>> when boost is disabled. Keep the existing guard during frequency table
>> validation to preserve driver-provided maximum frequencies.
>>
>> Fixes: db80ad776cd2 ("cpufreq: Remove driver default policy->min/max init")
> 
> AFAICS the stale QoS request should already make this
> Fixes: 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request")
> 
> (Testing this with boost disabled after enabling it, policy->max
> falls to 3916800 kHz but the request stays at 4185600 kHz.)
> 
Oops, just saw Zhongqiu already raised this.
