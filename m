Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797393879;
	b=ODxSSZvwVYQBznHJL+luoI8oAmUIwxF2onFMjSYkRxS60b9dZ4yPWPViL5BgjZ4BqP2Y
	 xqAU0eAfqQGW0P/E9hH4LFJkeyEGXGYrWOdyBPnehXl5GOKhYSc45ub6CrInxUzabwZv0
	 tlo2qJ1iAmPOqsHj1ZD6NA8GqkF4jBdvFuO2lziiko4UKObxLcn0AoEEW5YeddmyTMolk
	 3vbDLUX+2pkgoz7JwlT1cpXUvTicw4ZjaVcda3yOVLdv1jXbRmEm7L+bgWOLPKjnZu6Er
	 URtuUqFD6kKoILKXudPbnwfLl2tW1feROCcKoOtEwRWDtUQ0tw8yqy5/6pIScN//lvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393879;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=8uW/YjQoJXPlazLiswva1nkNiUASPsayzYLaYuzffw8=;
	b=WHzq0eq3Vmu9D+48Tei0KGoD0pM1q4ZL140XAl9Wz9bJ0G2EyFNZgPzMaT7pxusaue+9
	 t3cNEWLsG/5b6FLvlvmPjjcoPT2AarjvlPpCU7vL8lmP7CJVz2IxPdAe6kvwpgWrH8/fw
	 SbZUvZI5qiZJbopez+9l13YkwqSpE0gRQjjzR+EY0xBuuXKHa3pI/1gX0HxoNX4CUtagt
	 qUqHETWt84j83AGjMvcgbbEySMO5hadzRsJPLoBpVqy5D0y45fcRVtmjB3sxpM3M77HGT
	 2ho64GvTdAPiaMIrRQH1qDqm9t4xw/sufAdkPIUij+EMiangP4qq/b9uo5HHInCNkIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="ea/TLK5I";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.9
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013009.outbound.protection.outlook.com [40.93.201.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8613606A31D;
	Wed, 16 Dec 2026 04:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8613606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=ea/TLK5I
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HtD+9Tr7JW0aQzxCdYLR8U+vlcPNsQEvxVHnqnjHbjWtQHYUazsIRUbYWq4axoOBlNVVbYLYPaypDuJ5mmSQys0Xnbjcr1fElQFSRZeP0ZqKiD6nn7WHktLrCfWHKRuwS8YrN4QiBdxTEoj/h+cohRVXHxV1p9i5DpM1c5PEhI7ynPhefvpUxpL4JWjiCvScg1NxewH/c+4doKUX6GvMO8HEOH943Jw6rsvIe8SKIwiaDRUFKNwwubiJtWa7b0A8LfPde2EUdypbXAu8xQer7EVivyucccdReVVg5Pd4eo/gSTIkVBW+N3hfg/b4D2oDrhY5Wrmxvk+U2u3BQ/iahA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8uW/YjQoJXPlazLiswva1nkNiUASPsayzYLaYuzffw8=;
 b=usegg883TAb5r+bP5pEmSbHqxfhdZu1kotsUSs6Z7sgBk1VOkXSrTNFhp37xw0PBDNJQYW/XtM00nOD89EFArJh1X3PZvJCWxrWroJeYKHesqJc0kGOVkeBKyEfUaIA/l4/Qtgt6KtdNAyHeBj0WScOq/YWoyxrbra2ZV9KLaf0mN5nmMb/SiNJKGOrbq/YjF2vb4XnyMbXX2d3c4cc9yvoATGw4vQOEMI2k19EDSdgIeAhpYjFruNMP+rqy1SAJlUV0sdQM+l2Fa/RtYPvITL3Ek+alxkyXBoxO8U/d/mYFmqy9IwTqqUCJeg2xsJRu+bjZ00uknSY+pzNHEf5EeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8uW/YjQoJXPlazLiswva1nkNiUASPsayzYLaYuzffw8=;
 b=ea/TLK5IQ8h931hKcf2DeE++vlA9APqpZBXIEtNMQ6SYywxKb7cSu9tlhVRDk8X+aFdmDgTkKUzxEQtySYDux48zF/rG0wx35assTUGxDuqOJghNrD/uVTZUhwGKcvlZ+8b1lH3Lrea0iGvRJT7/6/56xCSgoUvbFSECagiwX37gP82XhJgWKdPSV8w2Tc3EZqkJDhZEb/zIyrMf63o6M79B7xUug97aOKLeZMsUKNoEbMCbsqqvw+kTjHR+p1oSJdY3sDbmbzVEk+GC9CdyhQ45/C5dkj9ymF6yb1mIqhljM7068TxyVLLO4ny68BZdpgPhRKaGzNNiLbaWphOkzw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by DS0PR12MB7583.namprd12.prod.outlook.com (2603:10b6:8:13f::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 04:04:31 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%5]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 04:04:31 +0000
From: Yury Norov <ynorov@nvidia.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Wei Wang <wvw@google.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: Yury Norov <ynorov@nvidia.com>,
	Yury Norov <yury.norov@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrea Righi <arighi@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ben Segall <bsegall@google.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Fushuai Wang <fushuai.wang@linux.dev>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Heiko Carstens <hca@linux.ibm.com>,
	Ilya Leoshkevich <iii@linux.ibm.com>,
	Johan Hovold <johan@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Maxim Kuvyrkov <maxim.kuvyrkov@grdncc.com>,
	Mel Gorman <mgorman@suse.de>,
	Mete Durlu <meted@linux.ibm.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sven Schnelle <svens@linux.ibm.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-pm@vger.kernel.org
Subject: [PATCH v2 0/5] Expose writable interface for preferred CPUs
Date: Tue, 15 Dec 2026 23:04:22 -0500
Message-ID: <20261216040428.1945148-1-ynorov@nvidia.com>
X-Mailer: git-send-email 2.53.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BN9PR03CA0706.namprd03.prod.outlook.com
 (2603:10b6:408:ef::21) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|DS0PR12MB7583:EE_
X-MS-Office365-Filtering-Correlation-Id: 9fcadf45-17cc-485d-d761-08df5b29afa9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|7416014|10070799003|366016|18002099003|261021135927099003|261021123027099003|10067099003|261026140227099003|261028144727099003|261102123227099003|261021121427099003|261022075727099003|261026121527099003|261022105027099003|261102130727099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	mnE5/LP3qS1+tWsgA/7FO4oRS0pXEzaQo3ZuFVHYews1/2etoBw4ZUdfAg5q8Y7gR7L/Ys8sOD9SczMKT27LELaA6C7QKs8PgMuWvHPOrhGKtW79QIxRqG0Fn6/y38ImbouEo5DkQQWllM2/9SMJWCBbRJ1X4fmeU5aUaSbtfMRv2NKk+mScr+mpEMTOYw68ICsyyvBZXVHeQhGEYpiveQ6wJOocZKucBixrszmxBc+XEcC3G3xf7erpyyVdtVj2UWtAoXguX9cJh3szx6ODSarnPvvq2HC0fVa0MY30E1VTUhbgB2nA6CzNOrsi8kA9jf/qVCnAVBYWOLqLFtNqGaLSgsTRlSfVNpzsALV4zDuAUCwPB8d3DYnOohDYE1hQETGO2G3FIkCVIT8QxlZ84XPC65fhSraHKmDkOOwJ5q5bwGYK70XNdbV7lqXjwOvM7nYUkGdsvQ18zjQIcluj1whfqH+LnkANFW7D5zFmgfd88zvTYpQo74xehwRBtDx98CiWR/WOaYEYFMiOexzJ+V6ztsCwCsqyYaJcqT9ua4bWOvzN4Ir5GFDocQhYBin3AhahkLcWOYQuzNJX1pMGxu4dz8GARsHmgO4aXl70fopG4j2kzt3+SWmUVfZWp6taQ/Lv+cSuyJovZ+iQr2i1k4ozYRasHq3WuZzSc417lCo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(10070799003)(366016)(18002099003)(261021135927099003)(261021123027099003)(10067099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022075727099003)(261026121527099003)(261022105027099003)(261102130727099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5NMZfY9Y0/m5wDFAsJ8AlISdGDnJNWJLowgUFdrP9BpoLa5CTqL/zVVORaHU?=
 =?us-ascii?Q?hMti32evEBMtckc87A2oPEIqTjJ4oSXQc0gTn2CFI3jErgPxK24vEYy/HqRu?=
 =?us-ascii?Q?ljOz/lbA+venn0l467vZtU9/QLhcz6TJvdqEIfRYgv48W+J8YQaYrurAFIRP?=
 =?us-ascii?Q?VcfyrTJG0hq7aMpZLhoWur/a+IYgjH7V7o59Efu/Nucyiczo1uqy1fRJ8nsB?=
 =?us-ascii?Q?FIdTp4RQ5Hh6GCzW/3GTQt7yEw1pILYhlrOZPkgKG3kmlB0NaPxtdy+h9qVJ?=
 =?us-ascii?Q?c1lObLpZOABFUBpKQ49DK8rFZ0ZJEI5wDXFnVIjrRwejlaKRSlN4jo2Ba2ev?=
 =?us-ascii?Q?2VSMj+pqEcvhlaAGJI1SIFBKdOd4jj3KnVhTaJNY5O0L7o4UIzzB6zh7a29d?=
 =?us-ascii?Q?Y9xB02IMww6SqVtNMtEkcvMMcN2gz9DWrxe4tZB/umy2buxpDuaVHEkXgeuZ?=
 =?us-ascii?Q?/3niZgicJJmmyXe5OKeRGVNR13EOpDfIVafqkNcDLECNuO9rxaJ6B5eFmD6c?=
 =?us-ascii?Q?QsoDIRCRTroGOGMR2xVcBZZyrhKvFW+mVxEkM37Vmdm4kmwVXY7XDndMD6qV?=
 =?us-ascii?Q?IHUQD67TrCc3AS/TbtqD2gItGkn2IHFsWWFi4c5Nw2HvIXJmPdtizGUuHhOq?=
 =?us-ascii?Q?Ne1G6nWg3BwUHsCiDJjGF6HDfnmVhfajkHHShR3j1D/1YMUXO3KztCU2BUXr?=
 =?us-ascii?Q?uqRKxSboCfTp3qAryUfSmZr82dSfX2xOUNwJE17r+Sd71lN21OgzufX4AXyh?=
 =?us-ascii?Q?9Pp4dBKVWB1kl82M1fHrb5s+9J3AVLBv/dezHKhL2S8RaG4oWxdzaYNSvHaw?=
 =?us-ascii?Q?M+tBEUmy6S3ZKwIp71jNTH1YlMCDd03JoO0ehHLDKw3Mrerl6tUbhs8zHhOP?=
 =?us-ascii?Q?ztlYMIHNNBbQxhHMRhUze8zX/JHpUUqCLrLz0ZKm+njHgq9YYh7RbXB5eI7+?=
 =?us-ascii?Q?OHOV9OKADUXYETNnbvMbuTmkH1a2ZkBoDGAPeujymmRGxt6KW37SZonJXQI8?=
 =?us-ascii?Q?aoMEcAg1nCQfjnm3OuZqzJxfpAwb5bGrQiyTcHKGg/OPyzNqX/cf+eezJSz5?=
 =?us-ascii?Q?tqd+faXJgy3mijUjfVVl3nrSXAhv+etlR6P/X3+oUZZIkwreimV92/iUJcUp?=
 =?us-ascii?Q?EMIWTNEzumXB32NXe8a0ABcTq/rqpmrocvv04c34qY0ptxfCVvTXnGiRWcg9?=
 =?us-ascii?Q?iB1WsfSB/GkkqOPNBMXdOm5lLEX7IaEMOsQ/qP3ORe8UonbtxbY3AMMsyOKb?=
 =?us-ascii?Q?tsR77uviv5HFfVq/0eqkQv8rJPUPQQYuNPlfPpyUN8nL9DSl9LUtaSfBlXgS?=
 =?us-ascii?Q?mxMiw7Tu4dy6EFp4k5CSWRqaLoXp/kstfsle5Mn0yCm+t/OI549B1TRvjrFD?=
 =?us-ascii?Q?F8fA3s0roPLIqG2J5w8muNkF6eqO8RptaDMMA3OXeSbnxkz9JHLcTJcpKRMu?=
 =?us-ascii?Q?/ohDtHaWuGPFFhm3O8CyYziXT0YLZ7xfR1uTG4GOnjp40iDWrbnM2BgmAEwE?=
 =?us-ascii?Q?F5SghPRdjWxsfN8Cz5in/zW/5wfGZ2AK+QclyHpLKfoIfW7CwGnb3sUvkazN?=
 =?us-ascii?Q?rtbQvutdb8EkSYrEn9LZ2xsCUOcFbbWYXGfdl8ZVeGuDzFIXG8i7fbJiv9nn?=
 =?us-ascii?Q?82hgUlneZ5OiSr8OEU+Rc+5trxsDBjug1mG/qQevONgeNYnI3FXVRa/jvxkI?=
 =?us-ascii?Q?EPK6Vad8x3nFMS0VNj3Leg8GXagTTgR1J0YvDk8CbDLX+cnxMe7+XYa1nfKV?=
 =?us-ascii?Q?3+XWPkS2XsP2YT7/ULrw2qqrf1DnkfHKpA5auom4Jk3TsFwjB7Mz?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9fcadf45-17cc-485d-d761-08df5b29afa9
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:04:31.4712
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L+EyO65XjATItXqff4DV72+mRBdUqrVd0QOMQUY83Y96xYlYmB+suq6qXd2LCuaqHz5m1FaECSgomA4jNaeZlA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7583

On top of tip sched/core + [1] and the follow-up patch
"sched/core: Ignore CPU preferences before relaxing task affinity".

The preferred CPU mask allows the scheduler to respond to external
pressure by concentrating fair tasks on fewer CPUs. The steal
governor uses this mechanism to reduce vCPU demand when guests
contend for physical CPUs.

Userspace governors such as thermald already detect and respond to
external pressure. What is missing is an interface allowing them to
communicate their CPU preferences to the scheduler.

This series provides such an interface through a writable per-CPU
sysfs attribute, /sys/devices/system/cpu/cpuN/preferred.

A common policy can coordinate how much each guest backs off. For
example, when training and inference VMs share an overcommitted host,
a controller can ask the training VM to reduce its preferred CPU set
more aggressively to protect inference latency.

On bare metal, thermald can concentrate fair tasks on fewer CPUs as
the package temperature rises. Cpusets define which CPUs each workload
may use. CPU preferences guide placement within those limits without
changing task affinities, reconfiguring cpusets or offlining CPUs.

The series preserves the existing preferred CPU scheduling semantics.
It introduces no new scheduling algorithms or changes to scheduler
hot paths. The steal governor retains exclusive control of the
preferred mask while enabled.

v1: https://lore.kernel.org/all/20261117022542.863028-1-ynorov@nvidia.com/
v2:
 - Rebase on the v2 CPU hotplug fixes [1] and move writer serialization
   and exclusive ownership here from the v1 fixes [2] (Shrikanth).
 - Replace preferred_cpumask_owned_by(NULL) with the unexported
   preferred_cpumask_claimed() helper (Sashiko).
 - Serialize reads of /sys/devices/system/cpu/preferred against CPU
   hotplug and mask updates so readers get a consistent snapshot.
 - Simplify the last preferred CPU check and use DEVICE_ATTR_RW_NAMED().
 - Consolidate ABI documentation in sysfs-devices-system-cpu and
   clarify prerequisites for the thermald example.

[1] https://lore.kernel.org/all/20261215022449.1757605-1-ynorov@nvidia.com/
[2] https://lore.kernel.org/all/20261113184257.621707-1-ynorov@nvidia.com/

Yury Norov (5):
  cpu: serialize preferred cpumask writers
  cpu: make preferred CPU policy writers mutually exclusive
  cpu: add sysfs control for preferred CPUs
  sched: decouple preferred CPU policies from steal-time accounting
  docs: sched: describe thermal control with preferred CPUs

 .../ABI/testing/sysfs-devices-system-cpu      | 35 ++++++--
 Documentation/scheduler/index.rst             |  1 +
 .../scheduler/preferred-cpu-thermal.rst       | 88 +++++++++++++++++++
 Documentation/scheduler/sched-paravirt.rst    | 17 ++--
 drivers/base/cpu.c                            | 77 ++++++++++++++++
 drivers/virt/steal_governor.c                 | 16 +++-
 include/linux/cpumask.h                       | 19 +++-
 kernel/Kconfig.preempt                        | 14 ++-
 lib/cpumask.c                                 | 73 +++++++++++++++
 9 files changed, 322 insertions(+), 18 deletions(-)
 create mode 100644 Documentation/scheduler/preferred-cpu-thermal.rst

-- 
2.53.0

