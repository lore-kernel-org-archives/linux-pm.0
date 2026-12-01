Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796112525;
	b=TEe3N1lQmQkzo1tFNweVEZ35zLePxQj+qkm3QsXfSOHfcc2Gz5zfMz/9udQAnuGGtS9E
	 xjQ8CGnjFa60E5QOIovRTD4JcFepyVXN3Pgd9fkUEoNdzQA0Dc78fuFY9Wv9VxVFOpYyY
	 1RtCbEc0vB0SDrDB1YX2jqae1LY2zc50oBESnZ8qsrt9RPpJJQlsfcOyX5VZ2NzXcVPqk
	 Bm0c5/UctOj5G55IAu6aVdcyOCo0aNUTy4pAJrvOWBlyhjVG4rH60rNIohG/MxU9fIAif
	 eBBe7jmljKYD+oumGKDNiilZqTcibg39j53b/nMqFX4agehu3/K4pACKkzNWk6j6OUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112525;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 CC:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=VYN2lNFolijqwBRokqoci675PaCc4YVqQyP+Z8/SR6Y=;
	b=Rxd4FNOQy2kgYmzZKO90W8PMrlXzq6ZAs1oLd0ff7ht/Wmgw4ciiIgfdJuvCkIkFnQ5X
	 m8oa4FAq6Rry+lmf3SJIFjkorAtXBqYqb0a8pkm6QqajtgzAHUCwcHsn476BBcKW62zny
	 2n5Uwze7L/fVPkK19yDAIgvZ2IT/f4ryDpD40Qoc6sNMItYdOrALjDStlrmUQMiCkWtB3
	 /1UGtS8hCiiaiLnIxLelVqeBIjYI/2uEd0fY/I5Mwd5svlF1DmY9yVx0Sizy1x0ycamEk
	 TFfPK5qjCaIUlvvBuy7OH2Xo6BwAWLG0U3tQpGCcSOpqEtgmnwkWyxpL395EF3IRoCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iYZyEx1W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.208.15
Received: from PH0PR06CU001.outbound.protection.outlook.com (mail-westus3azon11011015.outbound.protection.outlook.com [40.107.208.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8325606A320;
	Tue,  1 Dec 2026 08:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8325606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=iYZyEx1W
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gc+qvUPckzCE5ZecDwLejSfjXdJ9xkJMOGQA5bhBmG1z8RPcInriEQBjHu5ffUprhDfVKDeHYyeqcBNRN0DEX8ZojYjjnX94qXkteeV+m+uC0MrXSreJ6q+x13MheP+xkks3GezCwm2NZP+5CfdzyVJeU87S0msXiikqTADHQ62PcCe3t6giWQ7MtS1WLUFaJ8QnuhHlVw4FhvaD+S/VEXNj7knBu+tuHMOyJhG6oumuLED939+r+LqdvVRuw5mmeJROCDNc4AmMyTJMbZjpl2SFdqGTL/+b3Lbnm8Wlap2ut93hRZVp9YiD+X3KNV2qW5OOFS6yL+l/q8reyOP/cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VYN2lNFolijqwBRokqoci675PaCc4YVqQyP+Z8/SR6Y=;
 b=Hpi6TIAan+Plo4OePXsY1uAh06G3QXUMGMtxn3lmNzt8LeMH/ylPsgd60wywle2Yzy2C4tiIxfBz5mtcjrfW4AcSy9xrS6UimGEj27HGZZfF4wzuNkgUybVa9yza8m8l+BBOEzw2vb9Sh7+QJ6pE2SppdVlaOOF0TWMRujM+D6cI7EvdbKjaAF02nHb7C1veQI5x+VspLQYXyVRsOKaJqqSgHb6XatDlmIaPK1FaVnbZ4Ysa6zOYvYmtvPWgtPqb0+31j9ehH54aFWVg7YcxxUQnfx56WSeXRoaJsbqQweuuum2Om4PBRbmK7qBrVCQokffQgRxIc4uhl1gvJTJXNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=linaro.org smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=VYN2lNFolijqwBRokqoci675PaCc4YVqQyP+Z8/SR6Y=;
 b=iYZyEx1W6uaKhOoAf+ROSboVB+/obZFbJ2AHvNstpFOkfgrL/g5mw5bmBuwsZJMBo2yJUoyLlVIzc8nlnbmzukJk1BMLBArGWsJgezYZHoVTKA6NwFpKvh5meXBnYbMo8NOY6K/+X5ECAr+t/Dc1cjBtNWgnSg6D1T0wsqm9jbA=
Received: from DM6PR04CA0024.namprd04.prod.outlook.com (2603:10b6:5:334::29)
 by MW4PR12MB7383.namprd12.prod.outlook.com (2603:10b6:303:219::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 08:08:37 +0000
Received: from DS2PEPF00006E21.namprd05.prod.outlook.com
 (2603:10b6:5:334:cafe::89) by DM6PR04CA0024.outlook.office365.com
 (2603:10b6:5:334::29) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 08:08:37 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb08.amd.com; pr=C
Received: from satlexmb08.amd.com (165.204.84.17) by
 DS2PEPF00006E21.mail.protection.outlook.com (10.167.23.214) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 08:08:37 +0000
Received: from Satlexmb09.amd.com (10.181.42.218) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 02:08:36 -0600
Received: from satlexmb08.amd.com (10.181.42.217) by satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Tue, 1 Dec
 2026 02:08:36 -0600
Received: from [10.136.42.27] (10.180.168.240) by satlexmb08.amd.com
 (10.181.42.217) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Tue, 1 Dec 2026 02:08:32 -0600
Message-ID: <ece8c6c4-c718-4d60-a0e1-6d0aaf51844b@amd.com>
Date: Tue, 1 Dec 2026 13:38:31 +0530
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
Subject: Re: [PATCH] cpufreq: schedutil: Allow use on UP kernels
To: Vincent Guittot <vincent.guittot@linaro.org>
CC: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, Christian Loehle
	<christian.loehle@arm.com>, Ingo Molnar <mingo@redhat.com>, Peter Zijlstra
	<peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, Dietmar Eggemann
	<dietmar.eggemann@arm.com>, Steven Rostedt <rostedt@goodmis.org>, Ben Segall
	<bsegall@google.com>, Mel Gorman <mgorman@suse.de>, Valentin Schneider
	<vschneid@redhat.com>, <mehmet.fide@gmail.com>,
	<linux-kernel@vger.kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>, "open list:CPU FREQUENCY SCALING
 FRAMEWORK" <linux-pm@vger.kernel.org>
References: <20261129201053.80590-1-christian.loehle@arm.com>
 <80895dfb-a8d0-4ac5-af0d-8641ff8d3a93@oss.qualcomm.com>
 <a34edd1e-d6e2-4f10-85ad-a566c0b21e3d@amd.com>
 <CAKfTPtBE3uiLoAzES4gzZgDJCo=FBZo9redznNhdzJ7M9U7YUQ@mail.gmail.com>
 <CAKfTPtC+QULO3yD3vvzvk57cyD-DVw=A+F3WdUt-FJaFgmrC9Q@mail.gmail.com>
Content-Language: en-US
From: K Prateek Nayak <kprateek.nayak@amd.com>
In-Reply-To: <CAKfTPtC+QULO3yD3vvzvk57cyD-DVw=A+F3WdUt-FJaFgmrC9Q@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS2PEPF00006E21:EE_|MW4PR12MB7383:EE_
X-MS-Office365-Filtering-Correlation-Id: e0b2f29a-7588-44ae-997d-08df4f824d59
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|82310400026|7416014|376014|10067099003|56012099006|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261102123227099003|261026121527099003|261009223027099003|22082099003|18002099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info:
	B1xJG9adOlMEhxzHQ0aEREwwQN1EiH5+ClWksb+Hf2WSkOZLKOrzUZ78r20yCisrusdpJ0boYUQyvkLHMj4K7xGN7oY0UckO5uDSjrZ+ZeUYyVQadyYldBqYqdAlO6JhFV3/JUZwy82mQmawrmKKurB92D57UOJ1M2jY9fEekqd2JL9daSORtSVqH/i64JjkSMvzEVjEYP3ck8H3Zl2ZElcUDduuRD1hdz/2MrKDnRIUomW8sFlbhtQ65nZJLgYcDltcNUQyJX8CIoXfXO7FzFQ6wxPgxcT3rknhwsEn1JVuxdOg1pH+aaCbIzB3otlpo5OPc9ict8eBqybxs0hXkSgWwddEhjMj+R/ul1UxLahJ37/siUdBhlzRAohysSKfn1tZ+BwcJpHNyJhSpuF5gRlXb4eC4EFEmfW+z+tdSWFaiki9qqVR5dE3Ge/oI9oFXmZya7ddX/X4jZrI13be2N3J6l0DT7siYCNMbXjdWw5HnjqUJIeSQ1RYDi78v/+BUXw36Fay9Xe4qhg2ws9XsaIi+hbIVvZBRJnYx1X6WkDhFpeG/CumI006aPiPk682LUWydSb0lrGO4xaKJo+RQoT/zjbEL1vcM4xq1SStA6ztTtciY9XDUVkUJXnFwNtYavJKpblC3Su1b4K4LWZz6Yna7J7DMo1ZYWnjaTYUIv6TSPm3bZMPmwn15mKqD+mO
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb08.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(82310400026)(7416014)(376014)(10067099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261102123227099003)(261026121527099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(4143699003)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	aIj8KlJgcSSSQwG9zYgT9Zzcjy2ER0tRmGeY59Ee7fm6tRVkrBFq4XTrF05lT6pKC0Kyf3hK5BKzyclVwlmUaXQbCqwzz8SS7eMpgVxi60+t3X6sraeumOyrA9ivCDiDItNRVwg78ZJHZXa8G0nuwWy0zctqdyyjYvOp5/fyRjA3qsx5JgySJraOK5Ssj5ebUe4nYqFTofkNJD9LaBS0y1MfW8Th0n9ffrZ2spbGOPrzHl/615/XTewGorg82ptgz9TmiyRQPkJzypSoYjuugHf5N9y6j/IEpve+J0/qPSKlyWV8Jpg3SuTHmYUL4QkaFLEXLJl5pgKf/ct7/JWaoCv8s6wvF6GukC5tHESCdjF4oBsv/Nzb/wdPC4c9r7jbyVHnPtr2FUS1pA1Xnv2ieL6UdNOXKWyF7rJo6LAEMiHbvFkgFGZMprENL9uRdljU
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:08:37.1341
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: e0b2f29a-7588-44ae-997d-08df4f824d59
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb08.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	DS2PEPF00006E21.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR12MB7383

Hello Vincent,

On 12/1/2026 1:06 PM, Vincent Guittot wrote:
>>> @@ -15073,8 +15082,11 @@ void sched_balance_trigger(struct rq *rq)
>>>          * Don't need to rebalance while attached to NULL domain or
>>>          * runqueue CPU is not active
>>>          */
>>> -       if (unlikely(on_null_domain(rq) || !cpu_active(cpu_of(rq))))
>>> +       if (unlikely(on_null_domain(rq) || !cpu_active(cpu_of(rq)))) {
>>> +               if (rq->has_blocked_load)
>>> +                       sched_balance_update_blocked_averages(cpu_of(rq));
> 
> Why not simply trigger the softirq ? We already have the periodic
> update filtering in place

Ack! That should work too. I was overthinking this.

>>>                 return;
>>> +       }
>>>
>>>         if (time_after_eq(jiffies, rq->next_balance))
>>>                 raise_softirq(SCHED_SOFTIRQ);

-- 
Thanks and Regards,
Prateek

