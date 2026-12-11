Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987926;
	b=fsiN0nW/IQ4PDrUhelCgPDx6Im4c5VnB29CHTDelV3Q8zuCb/+mdtkrOF2y6OxqW1elh
	 ARcR5a+idCCsgzvqCm4AgRyjHaIUCSsmCSFKI83Hol33XfB57MvBMSTQc3Wsxk/nDFM5K
	 2pFmLHuhiQw/q+SOxaEueYvsCVIN5udJh4PhFUzz8c3CmdGKlI0968vYF2odDxuBvOF25
	 WAr8hZFsRcpDDcsoMkcd4R676B1TJn+zu+FhRkZmndpe8/OR11XjYzD2M04dw0/dYMJeM
	 27ObHeYvudUnUixco7wbU4GEeOOP14sZqkq9QhesWaf1i4YMyNgXjCnxnYEj6S4MG1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987926;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:References:From:Content-Language:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=crkNGYXbRP4Gj9i0LK2siPkGPiUf5a/hmewRDKU/7WE=;
	b=Rr8xoAc7IJuH6mr2Yf85ebV4Zy6c/n6hLoXUeDn0PKqXhhwSAf+U7FolKmwQliIhwFvD
	 bj8MAhBhP6P2jzSvucllGJWiWhigBC+cbp0xVOYUC/nHM+WfMhQxTJQ12HQUYG8Ca9us+
	 OcB0SuReObKnJYYTM6wEfwz+pYgG6ueobjN12xNjOU1HAUO0BKj9EyOhG0oJ7MqZIe1bt
	 hyVsv2zLEXArWEqD39biPRzdY0B+NSpI8BI3nIk24ODlQvVrZcFRUm0/++L5qx2bDAAjC
	 NlMiDXMy1KF2CBEwMYg0AwBtsIjgGbVAxCZcUQpqW6XhItTpv7/uWkerYATwrRdgiew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UOsM02ho;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32BD3606A31A
	for <linux-pm@vger.kernel.org>; Fri, 11 Dec 2026 11:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32BD3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UOsM02ho
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7C6F61682;
	Fri, 11 Dec 2026 03:18:42 -0800 (PST)
Received: from [10.0.130.226] (e127648.arm.com [10.0.130.226])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8A2CD3F99C;
	Fri, 11 Dec 2026 03:18:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796987925; bh=QjipMuV3WdIWplR1VhIbNCwJDvOPMnvL+XvEB+Vfvf0=;
	h=Date:Subject:To:References:From:In-Reply-To:From;
	b=UOsM02hon5FRe1bwoyIWJ6msEAuhGAuw2LZocJTXAFydBjjE63HyW2sT8zuoX3zoD
	 I2cgMiJc8ZBomXGcX4rGZcyt73Hh3huueSJBfQ2PuYv8Ze8MhZHRCQtNwfT3JTEbUM
	 ZDtc5dYaCMF/ZKlGt8xhQxJNL0ZTMhGNs3Gff3Fw=
Message-ID: <f5473bf8-0499-4bd6-8f15-6b1cf04af2e3@arm.com>
Date: Fri, 11 Dec 2026 11:18:41 +0000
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
Subject: =?UTF-8?Q?Re=3A_Fw=3A_CPUidle=3A_menu_governor_selects_C6_when_thre?=
 =?UTF-8?Q?ad_is_blocked_in_ppoll=28100_=C2=B5s=29?=
To: "Xiaoping Yan (Nokia)" <xiaoping.yan@nokia.com>,
 "rafael@kernel.org" <rafael@kernel.org>,
 "daniel.lezcano@kernel.org" <daniel.lezcano@kernel.org>,
 "linux-pm@vger.kernel.org" <linux-pm@vger.kernel.org>,
 "leitao@debian.org" <leitao@debian.org>,
 "luoxueqin@kylinos.cn" <luoxueqin@kylinos.cn>,
 "artem.bityutskiy@linux.intel.com" <artem.bityutskiy@linux.intel.com>,
 "lenb@kernel.org" <lenb@kernel.org>
References: <AMBPR07MB106881077316358CE2FC01C9180552@AMBPR07MB10688.eurprd07.prod.outlook.com>
 <AMBPR07MB106882739B13EF32FE384FC0280532@AMBPR07MB10688.eurprd07.prod.outlook.com>
 <AMBPR07MB106881137FE00BA8596ABF07180532@AMBPR07MB10688.eurprd07.prod.outlook.com>
From: Christian Loehle <christian.loehle@arm.com>
Content-Language: en-US
In-Reply-To: <AMBPR07MB106881137FE00BA8596ABF07180532@AMBPR07MB10688.eurprd07.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/11/26 11:12, Xiaoping Yan (Nokia) wrote:
> Hi,
> 
> Sorry, resend this with plain text.
> due to this error:
> Your message to <linux-pm@vger.kernel.org> was not delivered to the list
> because it contained a HTML part. Only text/plain messages are allowed on
> this list.
> 
> Br, Xiaoping
> ________________________________________
> From: Xiaoping Yan (Nokia) <xiaoping.yan@nokia.com>
> Sent: Friday, December 11, 2026 11:29
> To: rafael@kernel.org <rafael@kernel.org>; daniel.lezcano@kernel.org <daniel.lezcano@kernel.org>; linux-pm@vger.kernel.org <linux-pm@vger.kernel.org>; leitao@debian.org <leitao@debian.org>; luoxueqin@kylinos.cn <luoxueqin@kylinos.cn>; artem.bityutskiy@linux.intel.com <artem.bityutskiy@linux.intel.com>; lenb@kernel.org <lenb@kernel.org>
> Subject: Re: CPUidle: menu governor selects C6 when thread is blocked in ppoll(100 µs)
> 
> 
> Hi,
> 
> Add C6 info from the test env:
> [core@master0 ~]$ cat /sys/devices/system/cpu/cpu0/cpuidle/state3/name
> C6
> [core@master0 ~]$ cat /sys/devices/system/cpu/cpu0/cpuidle/state3/residency
> 650
> [core@master0 ~]$ cat /sys/devices/system/cpu/cpu0/cpuidle/state3/latency
> 170
> 
> 
> 
> Br, Xiaoping
> 
> 
> ________________________________________
> From: Xiaoping Yan (Nokia) <xiaoping.yan@nokia.com>
> Sent: Thursday, December 10, 2026 17:42
> To: rafael@kernel.org <rafael@kernel.org>; daniel.lezcano@kernel.org <daniel.lezcano@kernel.org>; linux-pm@vger.kernel.org <linux-pm@vger.kernel.org>; leitao@debian.org <leitao@debian.org>; luoxueqin@kylinos.cn <luoxueqin@kylinos.cn>; artem.bityutskiy@linux.intel.com <artem.bityutskiy@linux.intel.com>; lenb@kernel.org <lenb@kernel.org>
> Subject: CPUidle: menu governor selects C6 when thread is blocked in ppoll(100 µs)
> 
> Hi,
> 
> I have one application which can handle 4500 application events/second when system has C6 disabled, and handle ~3000 events/second when system has C6 enabled.
> Now I'm trying to modify the application in such a way that it disables C6 when load is high, and enables C6 when load is low.
> The application is aware of its load already, and the question is how to enable/disable C6 from the application at runtime.
> One way is to set PM QOS by using /dev/cpu_dma_latency file, but this requires root privilege.
> To avoid the privilege, I'm experimenting another way by setting a short time out (shorter then the C6 target residency) when application is waiting on socket message. My theory is because the timeout is shorter then C6 target residency, cpuidle would not select C6, and application will suffer less exit latency in such case.

Does the /dev/cpu_dma_latency work though? Or have you not tested it?

> 
> I wrote a test program to test this, it does not work as expected: latency is indeed lower, but the CPU core enters C6 even more times compared to not setting timeout, and every C6 enter (usage in cpuidle sysfs ) is too short (above in cpuidle sysfs) to match its target residency.
> Is CPUidle making bad decision here, or have I overlooked something?
> Any idea?

Hard to judge without seeing the test program but the 'above' accounting would indicate
it's working correctly. I'd still be curious if 'setting a TCP timeout' actually does
what you're implying it does here. The idle governor might not necessarily see it?

> 
> 
> Test env: Red Hat OCP 4.22, kernel version 5.14.0-687.65.1.el9_8.x86_64, with Intel(R) Xeon(R) 6781P CPU

That's quite an old kernel, could you also test it on something more recent?

> 
> Test program: 
> The test consists of one sender thread pinned to one core and one receiver thread pinned to another core communicating over a Unix domain socket. Sender sends 1 message in  every 1 millisecond.
> The sender timestamps each message with its TSC immediately before sending it. Upon receiving the message, the receiver reads its own TSC and calculates the latency.
> Test (both run 10 seconds, sender pinned to core 4, receiver pinned to core 5):
> Test case 1:  receiver ppoll on the socket with timeout_ts = NULL. Expectation: the receiver core always enters C6 and gets high latency due to C6 wakeup latency. 
> Test case 2: receiver ppoll on the socket with timeout_ts = 100 us. Expectation: the receiver core does NOT enter C6 and gets lower latency due to smaller C1E wakeup latency. 
> Test result: Case 1 passed: 8984 messages received, core 5 enters C6 8990 times, most message latency > 100us
> Case 2 failed: 8981 messages received, core 5 enters C6 12195 times, and all of them are too short for C6 residency. (latency is indeed lower)
> 
> Attached test log and source file for your reference.
> 
> Thank you very much!
> 
> 
> Br, Xiaoping
> 

