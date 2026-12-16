Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797393881;
	b=W9juyUyapSYY0oG/mayZgDyaCsBanunL9yPVM5fJVUM5hFL+rQxgzHSr5qjZD/1r2j4b
	 L3b4y5Z0nJd0mk//IxJeMpO31+BvQA7s1Gk6paGxCrpByC8PfwwM2gvW/zGxqcmjrt8dr
	 OObwDXem3A6iJSzeA1DbxZ3/dH9Cc1hVqeNSOQkYONt6U2i90SqfHAy6FdVwnDQvEltDu
	 3frOJ32+CRLWE4HSPmbWpCI4mqlDo8kczdQWHf8Olq8+n3EiNlW7rIWfXk9DxSlqO0N2d
	 m/N5/0jXehGj7BplbJrKAnJ9l144wKu5QJacr8VgKWLX+FHXelLySExaobslNmr2emA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393881;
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
	bh=z6DPbITvdO9a9nmByAlPbSDjcIr/MX1U6qrvV+KsBck=;
	b=IVez90uEa37kl4i+NhXNDMv+XBPS8HyQMDWDh0QtTGkV8QePH5Z/6cwSgyCwwkOicWPx
	 t4PZQnZDUBroWi1pE72ZgFo0FqlrX3xU9fezJLDDeD8q/Db1WffKq+TYWcnZKP0aLM+nZ
	 iFhyoVEHwMA2oQtHpYhLyJgLdAX/4iprBLgUwUoyFRe91pDNgkCnLg/Rr5P6RP6/axY5P
	 kMw7M1geasrxdsKfRIjIddnK80GIgOThcuYOWPOhPxGhxRq6KaBO3sjnDmJpGJ43JZNV+
	 G/GtxwaMwGkYk0a1CTsiTy6j2VMyU+Oy9LGgveMYV9QDmWQUZvcmfxIOgXHZzZfa/wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Cq78nl5Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.25
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011025.outbound.protection.outlook.com [52.101.57.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3088B606A31F;
	Wed, 16 Dec 2026 04:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3088B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=Cq78nl5Q
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bZRGNixc6CYkteiczD03U2KoRS80Gs22lSO8FCEw0yL8s0ZortMyc5cppMWFzajFGwXjLGCCsajzjfnYCi9Gi4uCUAinpfwvnw8Y7HBsF78KJ2x1oNqhAFpV8vR9oQk2mEMH1XIOQMG30J7CWYULmCfQjCmdnoQ41NnK1BnYlMeDbHI0pdB9/7TxBz0kvhLEFx9EKvTPNaCgY6e01zKcwquuvbDf++n4iVPG9YlCRtV98M9R27CsLFWftp42Omx3mV7Qfl0Qt47N3PLIqS4DNUoNclnXV3LoCgF8EjxF8doiqLwD1jr0qsxWYPJTmIwI8KgaZDD6lFOhokXZSt0Csw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=z6DPbITvdO9a9nmByAlPbSDjcIr/MX1U6qrvV+KsBck=;
 b=oL1Erxr/7lnwm3IR38nVTvdimtyBauPq+eL4aSF/tswTmpwsyJvWQaHoQyt5fm3h/cWgQoDjK/lg4DkayWaRWZkV0ota1CflinzKdLPQtChpJq6BEWPzH+zvk9NYKBuGr/68udFD6oKihKPex+VzBplguY1DLGuf8Dm2otWzlXO/D8S8reXDRQYDBrRuDg1VZwY40ug+nQ/s6E8r5G3BAF1bZRrtBMipe3YJPMxjx1iyNU5jp3d1eYdHt1hBVJ8Bz/qRzOwN+9K/Jt3t2do9VosceKlWFb4VMtDWtdAfLBIrhECqZHleo/vrwWGNck3RGiQPCP3c2G4okk5DZdy+sQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=z6DPbITvdO9a9nmByAlPbSDjcIr/MX1U6qrvV+KsBck=;
 b=Cq78nl5Qbo6jZu+5tWCbBNPNey5i+Bo8T2cS3/30rfIVtaGqDlcagywtTVH9rdwdsNO9MDhPOsxKlmcTA03b7FM3kHMrVZbwOr7vj9Zc30lXxrRHQtB8usV1a7xUKKm4PssOLe+VGoHKxn7aL2PenR9WR4mj5RS2L3KkbtfcDYftv51pUNsspC/kKMRCRzXajamCWGtIDsxTfT2MEjfu2FBVhbtNEwsa8sEVYEtM0Bngol0SNQaJFU1+c6g/nwLvFzeuI7lU93aGTGj5Lbu+jP8Wz1iQLxiIrInR4Q9XK8XrjR8ufsP+P8tzk4Ivqoi5kRF6N/Ff9HhPS+gxgH/1Cw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by DS0PR12MB7583.namprd12.prod.outlook.com (2603:10b6:8:13f::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 04:04:33 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%5]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 04:04:33 +0000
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
Subject: [PATCH v2 1/5] cpu: serialize preferred cpumask writers
Date: Tue, 15 Dec 2026 23:04:23 -0500
Message-ID: <20261216040428.1945148-2-ynorov@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216040428.1945148-1-ynorov@nvidia.com>
References: <20261216040428.1945148-1-ynorov@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BN3PR12CA0009.namprd12.prod.outlook.com
 (2603:10b6:408:2af::36) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 7edab900-ef86-43fb-ab8d-08df5b29b110
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|7416014|10070799003|366016|22082099003|18002099003|261021123027099003|10067099003|261026140227099003|261028144727099003|261102123227099003|261021121427099003|261022075727099003|261026121527099003|261022105027099003|261102130727099003|261009223027099003|6133799003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	x+o7wSkh0auCmdnCGS5CT2CdaBZIjhg7/rOmsy/yYjBmFmiiMhHSuvpeA+/rWWfVMFMqmsNdEyxgDTabkklA0CyX9MX/gp/qlVXw58mbi7dlQDeTJdfT3RHG7fGgPlcxmBj5sMn4Vl2cjEIUOtSscLPgMv323XfE+zdIE8cB/XwQJlnogD+frgx/Xkdl7CPAgZlQMW0fZCLzrB8yeZ3ZsFK/SkVgxqhfPK52Vqae+q3cJ7H4A4j/QcYyjj9RxEJdg1K3egBOpimYMv77G5Yz2j1esPzoRCphDvG3t9wZbs0PB9yx3MsgJSmxKeEseY6TgnT7AqDnamrWAIlMv4QGaeGN9FcAIUZ6uKrie59P+yYDJlLuY/EhrtXZanMy12zum08ZE5//XriuTd1eOlhQ9xqKQ5ffyFMO/ZTu3ABsmur90uSgVol/ZRWbUjqQlwU9NQ+vewHexdAF0ApLlxrAUUoQCqbVTmCZPQYR9581pj1pUuuqObdTnUwjWadNatSyYWBIZWU9yZGBvXFzreUy4HtlZn7uLeOTA/iu55kqBvgZaADd87mMag9h5lgp1FjVlGHYYftMzTTt0ByayyKOVwLbP34t3XtIpVIFaNyfVun6U6pMnlLOy3LT9En7kRHWhwYCv7IADxW3d+7lox2XrG2wCLNdB1N1rEXUd7jVxko=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(10070799003)(366016)(22082099003)(18002099003)(261021123027099003)(10067099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022075727099003)(261026121527099003)(261022105027099003)(261102130727099003)(261009223027099003)(6133799003)(5023799004)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?cbw2/CZitv99QbqhdIoJ644yCIz/FKjdP5j9YKBzf6Vbk6iDxdOwxqUU2smT?=
 =?us-ascii?Q?3EcCuqxmuTYW0B3EnrWozo0R3c2DBfe3rlzxrDiCG3hvkO5ISsgg8EthEj3i?=
 =?us-ascii?Q?q8PSnHKT6v+Yu3usVncTdsQoFu0k/xPBGkEiLaMN9A0k8LWzh3QJ6IolVZMu?=
 =?us-ascii?Q?svfAF7ZxD2c0E54YtWvNSdjvfYuZB/e0Xmqst68pwExBmVMu2Rx4NR2L1XZW?=
 =?us-ascii?Q?8iUJsp+ktlYmJ+7tTuNhqzUi/NbawbwYdKhuB8qJUv2BX52OmBintmCu+QYl?=
 =?us-ascii?Q?Tv6JSIU0x8TQs20nk8v0B6nEWSeh17nSL0/wLYLZ1IAEvdZEYAU1kadYXCLx?=
 =?us-ascii?Q?5KflI/E85JlilPmD7FgIFu6Naap9l8waoWoW71ITVD7kuryMz4gMMFpTIbt3?=
 =?us-ascii?Q?NjlbUz8MD9v56TRVibVE6tjr2l/l7FKKpia5wxo9wPgqdXBStsEZ1LglMS7S?=
 =?us-ascii?Q?nsVFRpIGjWN9eNTnf9c/8jPvJ7mj4UfdVil4himHWYYCAv8A2RZM9FpkVSZe?=
 =?us-ascii?Q?imC0jArBJfUq8h21P+PTwDdu+OkWayY1LnOorlpCNY0rY76+3xJ02Qi1LBDI?=
 =?us-ascii?Q?KACdlI1xD73lRqGQme2I7vIUMKiiVjyDZQot4ZDWLnxPcKndtCt7ypYwKGHP?=
 =?us-ascii?Q?fvBNnLD5MTDJ0c0inh8AtuOfev5fXXwD+Gb5ATd2/p+t3GdvsyVy0vOBiIz7?=
 =?us-ascii?Q?wsU4v3hU9puBeY74ji8MTc5In7POzeMOOIdQs04JUQRhRaf6Vs2ByvA5O94S?=
 =?us-ascii?Q?Eea+tXODlCFg4cCHK22pw6T7HX+g6YPNJ/wBgkn41P0f3/QOqxDEAoo96ZEf?=
 =?us-ascii?Q?iajgBtd3MSVX+tNXNevkkxKv/e3x+9LxhOtFejPPH+DOAmoi1c5hBwtug/kK?=
 =?us-ascii?Q?mW4rmlaUXNAnwMhFcwczr2IrkfqgV4XoweyavBlUum9VMSRluor7O/dqvk7e?=
 =?us-ascii?Q?zScwfsDzuz21eSsbunievV1e9qwFDGhkDZa7ktugUaaoaGKLbkJd4y8wjKyG?=
 =?us-ascii?Q?djtwjir7J7KLMhYOH4M8AxryCIPgKBD0/tRCu3YT1pVcBMLr6qlalhzOmuiL?=
 =?us-ascii?Q?gCTNoEhB8S9VxctA2oiqBmhb0eNYRsVHSmUjC74zLpYhGGsHhlvrmnKOzJuR?=
 =?us-ascii?Q?5pF51YTwV/f+9N8t4O3QuBElfiD7G+2O8xgFo0295bT6MUBUfKDRh7X4SBDF?=
 =?us-ascii?Q?BBFGiFMJm2Wa+rN9yr4dwmDctQTD+Yal5OSuXMGBoc0Ms5k9Y1x3Jcl81wT0?=
 =?us-ascii?Q?5FoVhoNfR/y/YCDo6cEAZkpNObWuvfLBTWAaUPsk3myF289jaUPVdAHWx4Bf?=
 =?us-ascii?Q?6cMRM1AJTBYTE2PYinjP+G54mBE6npyDuq0Y9XmpDyIkYDs20vdC773IKS33?=
 =?us-ascii?Q?V3CVUrM2hDKhpxhMwTZm/agKBWye65MbeCwusGaLalcyuk5cR4oFoO96e3zp?=
 =?us-ascii?Q?mvSzUedUhkDdVPM4uUIdyK7xUmdLJQl20VoHXbXj5xkFSYMmvKjTvtJFtBdn?=
 =?us-ascii?Q?InJz3JikSlKMugp/DZUka52sZLm5SRQ6Bl+sDr1+oFzsUovpndWZRVsHl8T/?=
 =?us-ascii?Q?0KJfxbg6uoBXKvVr0EJl6g4dwqphF9/bPOY+oGmhU6rrmzhUSyjQ2SMf0PIk?=
 =?us-ascii?Q?2JzY1kmL2JVWI19dHWCwy55bEmyEAVKFOMYrJsJS1SxBtxNEXQRhco59wfYJ?=
 =?us-ascii?Q?VlRWRO6G8zDEwcuQ5D0Oq/hUBd7ZpX03fZk36OSrA2O1Jsmke4hRppizAh8I?=
 =?us-ascii?Q?OI++n0pilkZ7879wF15FGtWNOgtmMW2GHt8Lh+DDLwjv1q8Q1KI4?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7edab900-ef86-43fb-ab8d-08df5b29b110
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:04:33.8379
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ZRegXfCQ7Wiy8xepUIFYUMEA47FiJkC3RtGY7ssaVPMB4V0bDnQX11iqdxViDEVnpjJZqb1O3KoFCHq3dflmyA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7583

The CPU hotplug write lock serializes scheduler updates to the
preferred mask. Drivers holding cpus_read_lock() can still race
with other writers holding the same read lock.

Take cpu_preferred_mutex after cpus_read_lock() in the steal
governor so the sysfs interface can use the same locking order.

Use the same locking in preferred_show() so that sysfs reports a
consistent mask even when it changes during bitmap traversal.

Link: https://lore.kernel.org/r/20261113184257.621707-5-ynorov@nvidia.com
Signed-off-by: Yury Norov <ynorov@nvidia.com>
---
 drivers/base/cpu.c            |  4 ++++
 drivers/virt/steal_governor.c |  7 +++++++
 include/linux/cpumask.h       | 11 ++++++++++-
 lib/cpumask.c                 |  6 ++++++
 4 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/drivers/base/cpu.c b/drivers/base/cpu.c
index 747915ff974f..2606edd357f7 100644
--- a/drivers/base/cpu.c
+++ b/drivers/base/cpu.c
@@ -5,6 +5,7 @@
 
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/init.h>
 #include <linux/sched.h>
 #include <linux/cpu.h>
@@ -395,6 +396,9 @@ static int cpu_uevent(const struct device *dev, struct kobj_uevent_env *env)
 static ssize_t preferred_show(struct device *dev,
 			      struct device_attribute *attr, char *buf)
 {
+	guard(cpus_read_lock)();
+	guard(mutex)(&cpu_preferred_mutex);
+
 	return sysfs_emit(buf, "%*pbl\n", cpumask_pr_args(cpu_preferred_mask));
 }
 static DEVICE_ATTR_RO(preferred);
diff --git a/drivers/virt/steal_governor.c b/drivers/virt/steal_governor.c
index 34a91121a2e1..b11576e17c4f 100644
--- a/drivers/virt/steal_governor.c
+++ b/drivers/virt/steal_governor.c
@@ -24,6 +24,7 @@
 #include <linux/ktime.h>
 #include <linux/math64.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/sched/isolation.h>
 #include <linux/topology.h>
 #include <linux/types.h>
@@ -143,6 +144,7 @@ static void decrease_preferred_cpus(void)
 	int cpu;
 
 	lockdep_assert_cpus_held();
+	lockdep_assert_held(&cpu_preferred_mutex);
 	cpu = cpumask_first_and(housekeeping_cpumask(HK_TYPE_KERNEL_NOISE),
 				cpu_preferred_mask);
 	if (cpu >= nr_cpu_ids)
@@ -181,6 +183,7 @@ static void increase_preferred_cpus(void)
 	int first_cpu, cpu;
 
 	lockdep_assert_cpus_held();
+	lockdep_assert_held(&cpu_preferred_mutex);
 	first_cpu = cpumask_first_andnot(cpu_active_mask, cpu_preferred_mask);
 
 	/* All CPUs are preferred. Nothing to increase further */
@@ -195,6 +198,7 @@ static void increase_preferred_cpus(void)
 static bool preferred_cpus_valid(void)
 {
 	lockdep_assert_cpus_held();
+	lockdep_assert_held(&cpu_preferred_mutex);
 
 	if (cpumask_empty(cpu_preferred_mask)) {
 		pr_err("empty preferred mask\n");
@@ -224,6 +228,7 @@ static void steal_governor_loop(struct work_struct *work)
 	ktime_t now;
 
 	guard(cpus_read_lock)();
+	guard(mutex)(&cpu_preferred_mutex);
 
 	now = ktime_get();
 	delta_ns = ktime_to_ns(ktime_sub(now, sg_ctx.time));
@@ -305,6 +310,8 @@ static void __exit steal_governor_exit(void)
 	disable_delayed_work_sync(&sg_ctx.work);
 	cpuhp_remove_state_nocalls(sg_ctx.hp_state);
 	guard(cpus_read_lock)();
+	guard(mutex)(&cpu_preferred_mutex);
+
 	reset_preferred_cpumask();
 	pr_info("disabled\n");
 }
diff --git a/include/linux/cpumask.h b/include/linux/cpumask.h
index b13d099474bc..1817d74399eb 100644
--- a/include/linux/cpumask.h
+++ b/include/linux/cpumask.h
@@ -124,6 +124,14 @@ extern struct cpumask __cpu_dying_mask;
 
 #ifdef CONFIG_PREFERRED_CPU
 extern struct cpumask __cpu_preferred_mask;
+
+/*
+ * Drivers must hold cpus_read_lock() and cpu_preferred_mutex,
+ * in that order, across mask validation and updates.
+ * CPU hotplug writers holding cpus_write_lock() do not need
+ * cpu_preferred_mutex.
+ */
+extern struct mutex cpu_preferred_mutex;
 #else
 #define __cpu_preferred_mask __cpu_active_mask
 #endif
@@ -1199,7 +1207,8 @@ void init_cpu_possible(const struct cpumask *src);
  * reset_preferred_cpumask - reset preferred CPUs to the active mask.
  *
  * Callers must serialize against CPU hotplug and other preferred cpumask
- * writers.
+ * writers. Requires cpus_read_lock() and cpu_preferred_mutex; or
+ * cpus_write_lock().
  */
 static inline void reset_preferred_cpumask(void)
 {
diff --git a/lib/cpumask.c b/lib/cpumask.c
index 5adb9874fbd0..06b9f3fd8fa0 100644
--- a/lib/cpumask.c
+++ b/lib/cpumask.c
@@ -5,6 +5,7 @@
 #include <linux/cpumask.h>
 #include <linux/export.h>
 #include <linux/memblock.h>
+#include <linux/mutex.h>
 #include <linux/numa.h>
 
 /* These are not inline because of header tangles. */
@@ -166,3 +167,8 @@ unsigned int cpumask_any_distribute(const struct cpumask *srcp)
 	return next;
 }
 EXPORT_SYMBOL(cpumask_any_distribute);
+
+#ifdef CONFIG_PREFERRED_CPU
+DEFINE_MUTEX(cpu_preferred_mutex);
+EXPORT_SYMBOL_GPL(cpu_preferred_mutex);
+#endif
-- 
2.53.0

