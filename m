Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797393892;
	b=KmT6+pbMztNW1n5ypu67TUvIzz/C1yv/lE1yFlCLnPpcokr0MNrvTqM7AsoziVJBwgKs
	 1n0oq3bWRVZUPLNPSjqypBq8MlpgPuJx6z2ir0upidihtPDsyVZ8fRD8EplDKgNIFl/4D
	 1PQd18nElH2Hdjolrbr7lF8hD1+iCI3qngw8ZtVnYn/VmNvKUhXbr0zorwacTTLSHezIq
	 zUH8h1mVSEyU/Cgjpf1PB7ZpSRGw10ueqsMm7WmL2rQuM9luzHgOSLAKm/lrzMdsbpjN/
	 ZbNsM67ooyokBZRCc8nJQ8757nTh6ctG144JLt/TyTh1HXtDDdTsBFj786Lernbbs3g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393892;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=EVSkrkxwkaajQkGkWuHpI/5GczzyONP1p4QackHBiFo=;
	b=3OD2R7E+HhEDZ3XN3cLhJWlS1GUjj+HdmnKE551ArQIGj7vaSYtl6G2spPV3jjuwgNc/
	 d0zx2Yx17YbnxbXkMrOxNyVfXXwZrm3OuDlhrRJlhDxZtE3JPTIayH5oqtqBBhW8xzoAJ
	 SzTDTSeAYL0iI2YsyfNmvYycqtkBB0tnLajwcPzz2NSnj95Cs56JqYtIEj8qZwxiBZNci
	 MS94mC9CCYgos2n3N9tWh5v4CdzW2g07zMQfrKniA1Zr86PSFVZekSJmJRf7wTKrmIaDF
	 +Z1L7DVgP6pG//bo7tL+gQxp5dRtp6J5LlYbTzyqeMlWo5i133MwCzxz6TB4VrjhWOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=imI4zNZ+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.46
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013046.outbound.protection.outlook.com [40.93.201.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44FCD606A684;
	Wed, 16 Dec 2026 04:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44FCD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=imI4zNZ+
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WiH6fowNf7YCOWgJZB7au/7vLHN/qQEmP2EcqNn5nCfmrf/Uy/AmOh4RMLiQWwn3WINpElYrApd6xvPUCk47xZ4t9ZnzzITDMFETG/9hS0pEzXS21FYJu45BP6FTobLAnYEFfQ2E8WxkmgwhtB1dteSrK1iJ5+ihklmXMD+Wce7afrMKpToR6Tj6ejci8fX0fxOj+lQ70Xy0uAH5RBYtGLG2k/HEYLdZx/3cbsaP8QDGTW91eivOhF8YrA7kl6E/KYmGsUDoOgmIzomw3mzXe1V9eZDKv8BdGBrNVb+Qezp/DzysX4tzNt60qZIUAXi7YDL6HH0Vv8WoSBSfA9a19A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EVSkrkxwkaajQkGkWuHpI/5GczzyONP1p4QackHBiFo=;
 b=B5XP5F3dwxgJF9dKxqJzCGlZJmjJxPf78bBTFMnRBC6ZMZMpK9nbrOhEh+IU7xyqntfG6cyn3sPTfVHA8PqD00Cw8wR42m4fkkerYzd5UA4M/Br0yZY1GO16E0+1HIGmYH4BxWudJcQDhyH5Qv+ir8NBI+pEI5UbWyf7ZKck41AMPuwW6uvJJONqvZ8HRelgpXQ5n/AZIHRBu5I2bYF19g2uWsZN27ciLdWDP+KyfcPCgQEYrnoZXro2uqwWw9kmxRRd26L/MbmvPtgmNtcfLR7JcQbCoyJTR53NUl1RjT5CpSolQSY+iW6/GmFlX7Zb6DvDZqmV4+d6WhiHfxrBmA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=EVSkrkxwkaajQkGkWuHpI/5GczzyONP1p4QackHBiFo=;
 b=imI4zNZ+d7VkVRUhnn4XZ/tgNybMwS0HAmZMC2UFt2wUah3eE4BzcmlQLKXeNRYyUtBIUITbDwwt+X8cVIR3HbBKQtOmqkw7p1t/vcB7+Z9eJEZXE98Nh5f6MvzLzfZGLhe+jL/k5JOS/pk31h2cUacD2PEUPrNhw1KswNvSPFqV5vVkURrMIIIrKsphDaEyYzDAf3SgRUPtiBVbbbIVu8uJOPlY515m8tYPVmB0+8ykb0BnGi90bHN9aCbqP4LlOYptCBam5ZawPig4qkBeFz/STs1R6ZhC28ut36VP7gYCBb6v38w6ET2QC6QZ7XxgLTRCYpv5LUUBtkWhS36GvA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by DS0PR12MB7583.namprd12.prod.outlook.com (2603:10b6:8:13f::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 04:04:43 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%5]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 04:04:43 +0000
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
Subject: [PATCH v2 5/5] docs: sched: describe thermal control with preferred CPUs
Date: Tue, 15 Dec 2026 23:04:27 -0500
Message-ID: <20261216040428.1945148-6-ynorov@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216040428.1945148-1-ynorov@nvidia.com>
References: <20261216040428.1945148-1-ynorov@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: LV3P221CA0013.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:408:2c6::8) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: f1c0f673-c512-46e3-27e8-08df5b29b61d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|7416014|10070799003|366016|22082099003|18002099003|261021123027099003|10067099003|261026140227099003|261028144727099003|261102123227099003|261021121427099003|261022075727099003|261026121527099003|261022105027099003|261009223027099003|6133799003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	vfvVyyP2vbA7IibxMkBsYU5kk3lchyLki1cVLFG3BIxbTrii+SDYZeVp+fzkP2IjWshk7+90VMwmulRLjtOr8vCTXtnNAcnlBPbrHLsca/zrImij6Rt9xoUjkdd2xFraacJXIqUz7zsyyIMRZwxH8Qeu9M+8zZQ63x4PP701FP09w2kQ7c2C/kq8t/CS/o8BSk3thplUpv7LkI5riizsvUM2P5PwwTYFuQhVlxPNh9U9CvwxyMVJnWnTj+hAMwC54D8Og8cVkYXrgsQsSDQ4W9G1VNBCGil8VwQXdCydYFwCRbRkwLQ5DmuvD4EB07onVndcG0XogmjSFXmsLrdDowarL5fmXAQbJYg46jqFt1BYPtVsg6HZVPzISqQyERIQB0yV0LVtw0pDN70jDsvn+BEsDOXAZM9PmsLedsTHRyw8bvkRtIolptZCXEy+RfBVEhTj2RfPlSGdDgR9hj95+X8zyyKrip3t+tTp5oVin4PEVjT03SDppIBRw5gZH+pIQ1VQps6E9+bMnc7ydK+ffuOx1SAzWVpzPUzBf18xVFOPH/E+S1kmxwN2k0PKgfZAjly/4ErErVjdDtvph+1qv6eOEjlX9z74Ig8Xy44cpPirXRUZPUjdEc2nxjLZBWmyasyPkz9/o7mLLH3/zSTfa+vH7f3yybyYtCuA7GVeaP8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(10070799003)(366016)(22082099003)(18002099003)(261021123027099003)(10067099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022075727099003)(261026121527099003)(261022105027099003)(261009223027099003)(6133799003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?T9n/v65BpEUAHVtaV1cVuvtyZpDOlxFBeja8PDowbrVlBIj8vlrAlr8iEsq2?=
 =?us-ascii?Q?jgUeQmfByJkKVHazj5kX4Mu/M0NeQG9wQXrwgpV3Kxmue1pZZ4E7mCOlsOxQ?=
 =?us-ascii?Q?hIU1AvzZElOjgi1dbGNJ3pLWUOAp6MWmiBnK9NWxJb81oenaWTqpRBGR7Kv7?=
 =?us-ascii?Q?ZARzg9KPuWgiNnFiDwyP4PllXi6H9LDR20hkKQBj0/Q9AztwZgINfjabO++S?=
 =?us-ascii?Q?rTWcxt3K7D/zNLXTjLAoLLEipzUzA5r41vPTixnEgiwpBHBCe8Ru5HQqfp7Y?=
 =?us-ascii?Q?7o06PWLjLhazy3fPXsHnY1DtUZuGesYCUlw62Qyu1B7hBGrMQO+0rgF4vN4M?=
 =?us-ascii?Q?ivAhlm9Gm99qw0mUu4guPjOQ5Z4r7LcB0OfSWC9zAh8asqN58OCWt1Vt8IYI?=
 =?us-ascii?Q?MZ3KUNfKXsV7uRkB2prtx5ST6Z215wOWkhVKpMGKoNu03bgXX7nZrjIUiOZ+?=
 =?us-ascii?Q?SciFnmkCtkT6B+kJ6DXOX6O/OmpNTk8sp3sZlNIQuby7t4ARCLEL6CgLmMxR?=
 =?us-ascii?Q?yoPCzzCWqFwbkxIVrCB1MZG5Hk94LKQViE6uDvR5opupskLonE/73/VYs2MJ?=
 =?us-ascii?Q?SDH0gLpu+UNA0TO7u89KpRl88O8iVIep2yYXTPmaW1DmN3Jqv+HCaTy3g2GQ?=
 =?us-ascii?Q?90GvbNPnWleMTdwbCObp9yX4Kg5/oNNbkvU47RrmsNF9x9esjIeYpLmd6kzz?=
 =?us-ascii?Q?I0bTTNAc7eNO6imZjdZt4jOxzfQZ50G9d/r6XYhpgKiUVYJlZA+aFyuF0Yj9?=
 =?us-ascii?Q?toFMgUSkcUG9A0oc9C1ozzne1yjiXdq9A7VxL43pJ3RFAsiyGT/wEImY/mhB?=
 =?us-ascii?Q?gwCRAHeyf1+xtdZ+oL4zphS2iXfXs4bB8nNNmfXtjyhVCvdV/3zee/1GfmgY?=
 =?us-ascii?Q?F/zw+avumSnNomH052gXb3W3be01sH+oPIs+GXcyAkkfYenMckXLK/yp1BNB?=
 =?us-ascii?Q?UmMb7oO5FzdIzWNqhLcbqqdXzPStLw3wIjyJYjiTioA0SGALKQMui2qTrJzt?=
 =?us-ascii?Q?qw1PY+hURYTQTKCYdOM4sSpVsX12d91DWndDtt6j4E+3v408Yq/FSmNT1F3u?=
 =?us-ascii?Q?PLbBD9k3uyGaXrzrrGfJPg1hPDb/V1zpPC9RWwRcgIPN/11TX1WxEXN+YqRd?=
 =?us-ascii?Q?h0+ff419+UsTZaqCZcfG42E3o00p+uxE1LFCvzcDvArvgYKyML55ZBGVvtEQ?=
 =?us-ascii?Q?9BDcFAGYIf+JlxtVlib2LOAJY6s67dBUfm6UOJLrMOBr4PyQZ2eR/aEcpr+j?=
 =?us-ascii?Q?XqWZZ599MPlJi6s8mFcxikOkuMU3j6I+BKvEcYLzFrc+05XSek7oeZnYYqQl?=
 =?us-ascii?Q?PpPRsA+xg/yT5shuWEr6bXbaoVVMqm1LVGg9Cy6LH2nVRDI4bkXsLzVFzu2B?=
 =?us-ascii?Q?JXnMQqd+tlLc2akzapAq+dmw2AfHbSWXLE+4eQwnudS/klGdNveFw2DVxrFH?=
 =?us-ascii?Q?KXM+A52ntH5aSnkzhMeHsGMk3uLaiHAB+tdNgOKlb4UyKTtZM3U2CMxUp0Bp?=
 =?us-ascii?Q?7ZOwCJiVy4XIlsYi1Vk/mRV6KltmPvrb5uuUtpnBL0igCKRYvliyyfIe5V69?=
 =?us-ascii?Q?MDm445kKEWMgp2CIRkRG12OAitPCdUBZl0FwyRKkmNi/1Y3neifNpspACROi?=
 =?us-ascii?Q?7fjVsWjMW2yzoXzn/nAwYkYwlNLPa/xQdLwk6HKE0V8ZFo7exll9FsaUPfF0?=
 =?us-ascii?Q?ihIrGcmCvcB88U81+LK+F50on2kHe24aYdJH07NARn8Kw1Caw/J5+vCEazc3?=
 =?us-ascii?Q?7CdenTsq46iVqZf/wyp65lBt0uMdWurR0MqBTVkYd/6JsC+tNQss?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f1c0f673-c512-46e3-27e8-08df5b29b61d
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:04:42.9621
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AO/WdjQ4r4O8+RMmObqgwwV16zIItccv12ZGWBDpPkdJyhptQgD4X1nVBZHR0AHEiSutfYnVSqvr7NYQOhJpMg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7583

Document a thermald policy that keeps CPU0 preferred, marks CPU1
non-preferred at 80 C, and restores its preferred status below 75 C.

Some Qualcomm-based Android devices, including the Nexus 6P, have used
temperature-driven CPU offlining. Preferred CPU selection offers a weaker
alternative that preserves task affinities and avoids CPU hotplug
transitions. If pinned tasks or tasks outside the fair scheduling class
prevent a CPU from becoming idle, a userspace thermal policy can use
stronger controls, such as CPU offlining.

Tested with thermald 2.5.11 in an eight-vCPU virtme/KVM guest on an
Intel Core Ultra 7 268V. Each vCPU is pinned to a separate host CPU.
Thermald uses the relayed host package temperature to control preferred
CPUs, with staggered trips at 46-58 C and 2 C hysteresis. CPU0 remains
preferred throughout.

No host thermal throttling occurred during the test. Guest events, with
sampled package temperatures and preferred CPU masks are logged as
follows.

Workload   Time    Temp    Preferred CPUs
      ON      0      42    0-7
      ON      1      57    0,7
      ON      2      52    0,6-7
      ON     13      56    0,7
      ON     30      58    0
     OFF     90      49    0,4-7
     OFF     93      47    0,3-7
     OFF    102      45    0,2-7
     OFF    106      50    0,4-7
     OFF    107      45    0,2-7

Signed-off-by: Yury Norov <ynorov@nvidia.com>
---
 Documentation/scheduler/index.rst             |  1 +
 .../scheduler/preferred-cpu-thermal.rst       | 88 +++++++++++++++++++
 2 files changed, 89 insertions(+)
 create mode 100644 Documentation/scheduler/preferred-cpu-thermal.rst

diff --git a/Documentation/scheduler/index.rst b/Documentation/scheduler/index.rst
index 791178ac8bec..25d1590d8217 100644
--- a/Documentation/scheduler/index.rst
+++ b/Documentation/scheduler/index.rst
@@ -24,6 +24,7 @@ Scheduler
     sched-ext
     sched-debug
     sched-paravirt
+    preferred-cpu-thermal
     sched-preemption
 
     text_files
diff --git a/Documentation/scheduler/preferred-cpu-thermal.rst b/Documentation/scheduler/preferred-cpu-thermal.rst
new file mode 100644
index 000000000000..1473a8447e50
--- /dev/null
+++ b/Documentation/scheduler/preferred-cpu-thermal.rst
@@ -0,0 +1,88 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+Thermal control with preferred CPUs
+===================================
+
+The following thermald configuration illustrates a cooling technique by
+concentrating fair tasks on preferred CPUs. On a system with two online
+CPUs, CPU0 stays preferred. When the package temperature reaches 80 C,
+CPU1 becomes non-preferred. Once the temperature falls below 75 C, CPU1
+becomes preferred again::
+
+    <?xml version="1.0"?>
+    <ThermalConfiguration>
+      <Platform>
+        <Name>Preferred CPU thermal policy</Name>
+        <ProductName>*</ProductName>
+        <Preference>QUIET</Preference>
+        <ThermalSensors>
+          <ThermalSensor>
+            <Type>package-temperature</Type>
+            <Path>/sys/class/thermal/thermal_zone0/temp</Path>
+            <AsyncCapable>0</AsyncCapable>
+          </ThermalSensor>
+        </ThermalSensors>
+        <ThermalZones>
+          <ThermalZone>
+            <Type>preferred-cpu-zone</Type>
+            <TripPoints>
+              <TripPoint>
+                <SensorType>package-temperature</SensorType>
+                <Temperature>80000</Temperature>
+                <Hyst>5000</Hyst>
+                <type>passive</type>
+                <ControlType>PARALLEL</ControlType>
+                <CoolingDevice>
+                  <type>preferred-cpu1</type>
+                  <TargetState>0</TargetState>
+                </CoolingDevice>
+              </TripPoint>
+            </TripPoints>
+          </ThermalZone>
+        </ThermalZones>
+        <CoolingDevices>
+          <CoolingDevice>
+            <Type>preferred-cpu0</Type>
+            <Path>/sys/devices/system/cpu/cpu0/preferred</Path>
+            <MinState>1</MinState>
+            <MaxState>1</MaxState>
+            <ReadBack>1</ReadBack>
+          </CoolingDevice>
+          <CoolingDevice>
+            <Type>preferred-cpu1</Type>
+            <Path>/sys/devices/system/cpu/cpu1/preferred</Path>
+            <MinState>1</MinState>
+            <MaxState>0</MaxState>
+            <ReadBack>1</ReadBack>
+          </CoolingDevice>
+        </CoolingDevices>
+      </Platform>
+    </ThermalConfiguration>
+
+CPU0 is declared with both states set to 1 and has no associated trip.
+CPU1's cooling states are deliberately reversed: ``MinState=1`` is the
+normal preferred state, and ``MaxState=0`` is the cooling state.
+``TargetState=0`` explicitly clears CPU1's preferred status when the trip
+is active. When the trip clears, thermald restores ``MinState=1``.
+
+Usage.
+
+Save the configuration as ``/etc/thermald/thermal-conf-preferred.xml``.
+Replace the sensor path with the package temperature sensor on the target
+system: the example assumes ``thermal_zone0/type`` is ``x86_pkg_temp``.
+Temperature and hysteresis values are in millidegrees Celsius.
+
+Make sure preferred cpumask is not claimed by a kernel user.
+Start with both CPUs preferred.
+Stop any existing thermald service, then run this example as root::
+
+    thermald --no-daemon --ignore-default-control --poll-interval=1 \
+        --config-file=/etc/thermald/thermal-conf-preferred.xml
+
+On SMT systems, control all siblings of a core together when the goal is to
+idle a whole core. CPU hotplug can change the preferred mask independently
+of thermald.
+
+See :ref:`sched-paravirt` for scheduling behavior and
+``Documentation/ABI/testing/sysfs-devices-system-cpu`` for the
+sysfs interface and hotplug rules.
-- 
2.53.0

