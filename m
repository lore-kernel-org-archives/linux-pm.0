Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.19
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797393885;
	b=UsVdyDPxLQrRoa8mA+uwWvV8H7hx5W4zBZ0yq1eOc5myIYbswvAHMLwps0GmcMqEvPvI
	 dBLKzess6Ox48yA5NAokEWlM+UwGbSaa4drn+Uah1YssMDOI1tlsyhRB9ja+8GCUDATtf
	 leVko+KZImy6Ga5jJql3dT9036K3gZDSWPAqDCv206bI2HuzcZPZynbQ8YJfk/q3wEm0s
	 2eG+j2oovJ3oMC5vivs1sNGoBSaacpOCOK8But9a52G0UvZyx3T+vx7uaSxzWfB2auYkG
	 tIvpG2g3+U9J54AHFSbnvK0jAx5YgZ6QSzMf27htbpORbOd+sOk4XWGuMv04dF2fSTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393885;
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
	bh=OuaT11ixFvr5x5ToSUntUdX4hUuQyvNLejmujfF3QNo=;
	b=vwU5BOay34SvgVr+gWewbp4q6Xf+8v2UOzYBpMSrQfsVst1D5oermofZ80mKkujtLbA4
	 JxVvMVl/ReDtmdxIMaX1zYfpnJDg5mHnFsYrBJwn6V9gBXxCEoYIGbVOY6vjem8Ra79C4
	 r8dO9/lkFLLxozDgNbV2YjCQUfqZVr7ooB50fnsQJYCPAdAEKDyaJt1CM98HBJDGDn7rv
	 bvbnme8il4ixCBR9/wp3YBsVhU30GD8MH5uXJLAtul0nZnmqFepvTE25ZmJHeUzgztM4R
	 RAjLCXlvVo/rSAxLFWEFZrYlwG53tP0gxOxXwddc6i1J/Y43hAQL8yj5eBW0mBgnw+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=s7B4kZCO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.209.19
Received: from PH8PR06CU001.outbound.protection.outlook.com (mail-westus3azon11012019.outbound.protection.outlook.com [40.107.209.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BF2606A324;
	Wed, 16 Dec 2026 04:04:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5BF2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=s7B4kZCO
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AAbu4NWVPCfOB9dJLEn6f+SEFbI8pfd0ff76dFkS9f7kA9oK+8Ta/op7eLYh2lPktcjas358vATxwinLQl6VqanSv4eD4DUHCSkhH7ZQV1+8ywUbiE1UGvHAhYIw+yk5Vp62ptJ4QBXeb0WrQpSafRbsPbiWmJFHaLcAsH546/3y5zzGR71p2n2SwnUoOY0kw/H/HcfjxnqsaRWfYAT7PfrUYdfOQMxIuHK51YjaF3A41diwnD6sDNuQEWVr7j6X2Wo8tIbrvVNTVd5rR9fWnGQ3C5yeavpz8H9jY+tdOyUj2rGqT1aQeLn7IWTgusBBYx7wa+x2zWdUxeU9ZmBfOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OuaT11ixFvr5x5ToSUntUdX4hUuQyvNLejmujfF3QNo=;
 b=GbalkchkvhRISWax8yVPlOwAN1EpnyiMwMWCeobkf6MQSbnfEhmdYPPgh6bs/yrYo696gpBoqyjGPhBWj2REtZTMG9EHBFOMlC2QrcANPc7UoC0RdcdQTAw81SwE0yIOGZQwOFaQ9klNFoJguPSALUgVSKyZOm+eJfqReNy9GLRDNj3Qark9QEq0uL6efg+t8dPSOxCpNbVhocp2NCTYac8s1W2A1adFH3rXTvjpKRPoVmeKfePM8URIubDCNe0Ox+VAiuW2vnvEnCCRscwhG0Afk3z/uNO4fid61JzwJUWOFXIac/JKSLV+tjOEc3U0C6UxDS5ypSbpCHcmKB9xXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=OuaT11ixFvr5x5ToSUntUdX4hUuQyvNLejmujfF3QNo=;
 b=s7B4kZCOONkFt0+qZTQ6I2g/laFVG46rZ0OB99UQnQ8LPwaCupWr6is/1La2T74j1tPd7S11pYuiNkjLXqAJ3jHK27pHJ9RFxeSM2fFkL0dcFTAuFqECzDgdaIEJoSq/NTkpW/zQ9GiGxokN/unhb3HfhSIgP5YtTANTu4duK5iZCoTMOaZIhtWf0d77XYLcUXTyQU6nIiSC/3bbLXe2EI7DajQaQywPRMfOFDP8OqSB2d6q0wAu1uTY4592Jr5Hi5nuIizJPIwigbV3HEpFvYFAlgj/SOfegJFieOcuVy186/gwV6Ng2zz1cPAVtC0c5C3B6HQaAPEYm+2CBtngeg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by DS0PR12MB7583.namprd12.prod.outlook.com (2603:10b6:8:13f::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 04:04:37 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%5]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 04:04:37 +0000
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
Subject: [PATCH v2 3/5] cpu: add sysfs control for preferred CPUs
Date: Tue, 15 Dec 2026 23:04:25 -0500
Message-ID: <20261216040428.1945148-4-ynorov@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216040428.1945148-1-ynorov@nvidia.com>
References: <20261216040428.1945148-1-ynorov@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BN9PR03CA0698.namprd03.prod.outlook.com
 (2603:10b6:408:ef::13) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: e88e1b6c-c343-4638-2fda-08df5b29b383
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|7416014|10070799003|366016|22082099003|18002099003|261021123027099003|10067099003|261026140227099003|261028144727099003|261102123227099003|261021121427099003|261022075727099003|261026121527099003|261022105027099003|261009223027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	+nv2c2ZKK/SV7IcEC/75okKkxhxySTOlrg2y5HDMqiCVMwPPnFh96EhsBQvwrdEdeOLt7pUeLkja2gLfKShurScCYVdiwXSSlknLDum022fVWIR3w35Egp69KVUKRLT4WwwbCOrAZ/CQWGnlXYo8unBxTVntwJ1JoQWm2L7ArzFZDaKN9oYK2kaqiNssH2L4K93AYXqPsPP+rezDkxoe7rTsiX7Yv+w7wL7V4LH3x/jMklLmOyoGNxtyx/cS/Y7ZKbhRqnbxNejza/nYPQGB6K+jEcwORvnUFx4vVswJFe3DAI2U3pbjmgvEcXyGq2n1tujzdmJwjfx1G4kYfapeyK/TaxzzIBEAxgr0GXjoJxXYfR7Wrr7wXAtBs78QqhLTGad+2IbQ+pieoR1tUYMUq6n7XiJeQsLirTNIf5D5ZJrKX1PEgo7q6loAaHU3d1YOSvoqGzjnZJaorUlOZrqeIRBc3l9l8TyP0B1kE8NX5lSVx9CSb3bDkjXKCBR+ZnyTle+WVPRCnR7+orws1othYITNmzEdEU2nocOJNRfMfAS+7+pa2Ea9DnaLKwSovI7yJTn8fIUTNLpnqihmbvAEAUp1ldZwN/d6wfNSkTr5eJYWZ6ckTbRkmuoygWmLyF7ykSNcSgvxUQhSBSM8RMlngacOGoBjRfzLo8Yi+cMMjoY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(10070799003)(366016)(22082099003)(18002099003)(261021123027099003)(10067099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022075727099003)(261026121527099003)(261022105027099003)(261009223027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xKfPqZN10j4XFvL63XW+zrHK4iYZIfucr0uNJjap4oifqTpiOpWiyk6mJSNt?=
 =?us-ascii?Q?tWdyiMHTC8C6+bylRRUx4fWCR2WnEjYQAMcVN34al6/fxE4mBodURbfNLUTq?=
 =?us-ascii?Q?EcyPw/NG5KRVisJ3FLHc69TowOda7woxVbzBJle4ajL8WnQ5uTtN7P/VnoTX?=
 =?us-ascii?Q?plIT6f/nOw1Egpe0IlybXX7PWdeSAxR6h18H+yYg7A7FpzdxFWoLyHwLrKM4?=
 =?us-ascii?Q?QotyDfs2tBFGbPTgXYkXyEU+ohpMLFoC6P6fVsL7LDW6DD1K+JasJIf9qVWP?=
 =?us-ascii?Q?kAUqTPcvJKGpbuq1AVmFJm6/NFBLOVpz1UyJfkynMLpgMPPjfvBTyS5DEO29?=
 =?us-ascii?Q?tt0CFFaX8wB8ViX8Jl3JNg/x7yw4S/umDUCOkyDIUNPuBQrJE1fnr/aesZp9?=
 =?us-ascii?Q?B9S3f9GJdEgGFCeuYRAJ+DtD/St3N465pK5TPevHmy88hou14BSr5fQVxcid?=
 =?us-ascii?Q?zbU2mUIGvvZdnXmaRDte4enIl8pnVzjbJOyzMjirxnXzHaK1rsUXBAQKfgsB?=
 =?us-ascii?Q?nN9pFaYDZU8oTyXzjpLn+iIZWqBxQ5vvwxDbjOZJwZBk+vj/ii6dryywroTI?=
 =?us-ascii?Q?j8Jc/ol4q4RvfeEuBNHckyz7WfkxWedZbekEd4wU/kaSR5P2DEYUfoKiWCar?=
 =?us-ascii?Q?yd6GnO1duSXkULjU9LeSg4maDSXD+lemDny254MCj8XZIwYshw0Fy+n8berp?=
 =?us-ascii?Q?dyikVge6oBDKgE0q8nbg7dKTGb1bHLcYi8Fni5vdA+sSd7xLvRsv+U5GkUQJ?=
 =?us-ascii?Q?co56xpTPtRTd5NC/tZM7g0RhADZ6H8fTun/NRC3qscYqxcK793Cy1sFKfpbi?=
 =?us-ascii?Q?FaNT0iCuyd+aZYx/8SO5k+PwG7UOMA9MqU5370w/reFDBHi7eQmcbZJ94liW?=
 =?us-ascii?Q?oxkcf+dvK/EneT9Kq5PINlnCqUF6ZWS9pzkdfiwAeKBhpy2j1AOUhoWOxAK2?=
 =?us-ascii?Q?myLK07TIxgsUry1dZr7/OBJe3B82IlJ7+RbzSNF1ETpbYdX4pvvuUIFVRmKe?=
 =?us-ascii?Q?CV9tO5Xz0LAey57MsgTvnan/HgVWnCFhydcDjrUnHqq/9gxcx8qD4RpksouY?=
 =?us-ascii?Q?dS7RuwDg1veXVMdE+TPJpUGnbof4ObYB0+ijisM4pKmEdG/4SvyNUkQfxIV1?=
 =?us-ascii?Q?mbNf80OfiOiYilSORwerMyFXn2nRNO0fELDuWgeoFMIsoOh1qj3Up6OeG6hq?=
 =?us-ascii?Q?9+KVkjcYT6HppLpuYBYuhI7id1c9ogj57qHN2rML9E6dRzjHjJwaqpbAMeK9?=
 =?us-ascii?Q?k0AkMA2HdEvd7QgE7HB9kB4q78GvuBer3ngDaynrp2AsYPsCh5iSCpSbqXFg?=
 =?us-ascii?Q?iLGezKix/GCgIwzcxxT7CH2ZUzpuOaBvW6tp0gojoJH1mjT3wfmqwus++QRm?=
 =?us-ascii?Q?otKQ8TxHLnYIk1mrBNRYwMTF6j6I7T5Ujm552QhstuoXoBIlnR0fIhhLqteN?=
 =?us-ascii?Q?AP/G/0koh+DRZztgSG7pNRVdLPtcu5x+zmUxfJa+ewNjll5qQAf9GHRCaq9z?=
 =?us-ascii?Q?fagIv+9UZ8qYmICDT5JSl0wXqtFxz9rKcj22AreNqPaRnniyNcOdzSyB64LJ?=
 =?us-ascii?Q?cJ0w0THhb7sA0KbS/ZXDGM4R7AJ1wu2R2BWgKZkHqAfYwOX8y1Deq059jDtL?=
 =?us-ascii?Q?/M6Nza5ET9o6OKW3ngERdWFutesNVrcM99YYlZ9TcIMNwAZu0ydHRTxICDMd?=
 =?us-ascii?Q?f1hwrQdx5qko+uybqLvGNh8UREyAArqlPeV6/udhCbpMdU15T+zi5+FcGN/t?=
 =?us-ascii?Q?TC7x+Us0zNl47kX0USD0zFKwezYhAJIVV4geSlutQRJr1FUP1Rju?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e88e1b6c-c343-4638-2fda-08df5b29b383
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:04:37.7015
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +pwyWFz4nUvkRUo/jaRY+p11gBOpLr/a+uoFX4GRBrx0nBAFg3J6hXcKSgUVKyc1CmBa0DBhK2MH+hW4/eswSg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7583

The steal governor reduces vCPU demand when physical CPUs are
overcommitted. It relies on cooperation between guests responding
to CPU contention in a similar manner.

Cooperation, however, does not necessarily imply that all guests
should reduce their vCPU demand equally.

Consider two VMs running AI training and inference workloads on
the same host. Inference is latency-sensitive, while training can
usually tolerate a temporary reduction in throughput. Under CPU
contention, it may be desirable for the training VM to give up more
vCPUs to preserve inference latency.

Such a policy requires coordination between guests and knowledge
of their respective workloads. In a centrally managed environment,
a userspace controller can use this information to distribute the
required reduction in vCPU demand among cooperating guests.

Preferred CPU selection is also useful outside virtualization.
For example, a userspace thermal governor may concentrate fair
tasks on fewer CPUs in response to rising temperatures without
changing task affinities or taking CPUs offline.

Add a writable preferred attribute to each CPU's sysfs directory.
Allow userspace to control the preferred mask when no kernel
governor owns it. Reject attempts to select an inactive CPU or
deselect the last preferred CPU.

The interface may also be useful for debugging and benchmarking.

Signed-off-by: Yury Norov <ynorov@nvidia.com>
---
 .../ABI/testing/sysfs-devices-system-cpu      | 27 +++++++
 Documentation/scheduler/sched-paravirt.rst    | 17 +++--
 drivers/base/cpu.c                            | 73 +++++++++++++++++++
 kernel/Kconfig.preempt                        | 12 ++-
 4 files changed, 123 insertions(+), 6 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-devices-system-cpu b/Documentation/ABI/testing/sysfs-devices-system-cpu
index 545687ebadcc..6a9da3ee1093 100644
--- a/Documentation/ABI/testing/sysfs-devices-system-cpu
+++ b/Documentation/ABI/testing/sysfs-devices-system-cpu
@@ -830,3 +830,30 @@ Description:
 		degradations due to underlying physical CPU contention.
 
 		See Documentation/scheduler/sched-paravirt.rst for more details.
+
+What:		/sys/devices/system/cpu/cpuX/preferred
+Date:		October 2026
+Contact:	Yury Norov <yury.norov@gmail.com>
+Description:
+		Read 1 if the CPU is preferred, 0 otherwise. Write a boolean
+		(e.g. 1/0, y/n or on/off) to change the preference. See
+		/sys/devices/system/cpu/preferred for the full list.
+
+		Preferences affect fair task placement without changing
+		affinity, cpusets or CPU online state. Fair tasks may still
+		run on non-preferred CPUs. Writes do not migrate tasks
+		synchronously.
+
+		Writes are serialized. Writing the current value is a no-op.
+		Selecting an inactive CPU, deselecting the last preferred CPU
+		or writing an invalid boolean fails with EINVAL. Select new
+		CPUs before deselecting old ones.
+
+		Reads and writes may fail with EAGAIN during CPU hotplug.
+		Retry the operation. Newly active CPUs become preferred.
+		Deactivated CPUs lose their preference. Offlining the last
+		preferred CPU makes all remaining active CPUs preferred.
+
+		Claiming or releasing the mask resets it to all active CPUs.
+		While a kernel governor owns the mask, writes fail with EBUSY.
+		Reads remain available.
diff --git a/Documentation/scheduler/sched-paravirt.rst b/Documentation/scheduler/sched-paravirt.rst
index 311cdbf2722b..fe530f180853 100644
--- a/Documentation/scheduler/sched-paravirt.rst
+++ b/Documentation/scheduler/sched-paravirt.rst
@@ -24,7 +24,7 @@ a subset of active CPUs. In most cases preferred CPUs will be same as
 active CPUs. When there is pCPU contention, Preferred CPUs will reduce
 based on the steal time. When the pCPU contention goes away as indicated
 by steal time, Preferred CPUs could become same as active CPUs again.
-The policy decisions are to be taken by driver.
+Policy decisions can be made by a driver or userspace.
 For example, steal_governor. Look at its documentation for more
 details. (``drivers/virt/steal_governor.c``)
 
@@ -42,13 +42,20 @@ This is achieved by:
 ``/sys/devices/system/cpu/preferred`` prints the current ``cpu_preferred_mask``
 in cpulist format.
 
+Userspace may control preferred CPUs through sysfs when no kernel
+governor owns the preferred mask::
+
+    echo 0 > /sys/devices/system/cpu/cpu1/preferred
+    echo 1 > /sys/devices/system/cpu/cpu1/preferred
+
 Notes:
 
 1. This feature is available under ``CONFIG_PREFERRED_CPU``. Driver which
    makes decisions should enable it. For example, steal_governor driver
    (``CONFIG_STEAL_GOVERNOR``). On enabling the driver, CPU preferred state
-   can change based on steal time. Without the driver, preferred CPUs is
-   same as active CPUs.
+   can change based on steal time. Without the driver or userspace
+   intervention, preferred CPUs are the same as active CPUs.
+   Only one kernel governor may be enabled at a time.
 
 2. This feature works for the FAIR class only.
 
@@ -56,8 +63,8 @@ Notes:
    to run based on its affinity. But no load balancing happens if it is affined
    only on non-preferred CPUs.
 
-4. Decision to change the preferred CPU state is driven by the kernel.
-   Hence it shouldn't break user affinities. One of the main reasons why
+4. Changing the preferred CPU state doesn't break user affinities.
+   This is one of the main reasons why
    CPU hotplug or Isolated cpuset partitions was not a solution.
 
 5. This feature works best only when all the Guest VMs enable the feature as
diff --git a/drivers/base/cpu.c b/drivers/base/cpu.c
index 2606edd357f7..3344e389daad 100644
--- a/drivers/base/cpu.c
+++ b/drivers/base/cpu.c
@@ -146,6 +146,73 @@ static DEVICE_ATTR(release, S_IWUSR, NULL, cpu_release_store);
 #endif /* CONFIG_ARCH_CPU_PROBE_RELEASE */
 #endif /* CONFIG_HOTPLUG_CPU */
 
+#ifdef CONFIG_PREFERRED_CPU
+static ssize_t preferred_cpu_show(struct device *dev,
+				  struct device_attribute *attr, char *buf)
+{
+	ssize_t ret;
+
+	/* CPU removal drains active sysfs callbacks with cpus_write_lock held. */
+	if (!cpus_read_trylock())
+		return -EAGAIN;
+
+	mutex_lock(&cpu_preferred_mutex);
+	ret = sysfs_emit(buf, "%u\n", cpu_preferred(dev->id));
+	mutex_unlock(&cpu_preferred_mutex);
+
+	cpus_read_unlock();
+	return ret;
+}
+
+static ssize_t preferred_cpu_store(struct device *dev,
+				   struct device_attribute *attr,
+				   const char *buf, size_t count)
+{
+	unsigned int cpu = dev->id;
+	bool preferred;
+	int ret;
+
+	ret = kstrtobool(buf, &preferred);
+	if (ret)
+		return ret;
+
+	/* CPU removal drains active sysfs callbacks with cpus_write_lock held. */
+	if (!cpus_read_trylock())
+		return -EAGAIN;
+
+	mutex_lock(&cpu_preferred_mutex);
+
+	ret = -EBUSY;
+	if (preferred_cpumask_claimed())
+		goto out;
+
+	ret = -EINVAL;
+	if (preferred && !cpu_active(cpu))
+		goto out;
+
+	if (!preferred && cpumask_equal(cpu_preferred_mask, cpumask_of(cpu)))
+		goto out;
+
+	set_cpu_preferred(cpu, preferred);
+	ret = count;
+out:
+	mutex_unlock(&cpu_preferred_mutex);
+	cpus_read_unlock();
+	return ret;
+}
+
+static DEVICE_ATTR_RW_NAMED(preferred_cpu, "preferred");
+
+static struct attribute *preferred_cpu_attrs[] = {
+	&dev_attr_preferred_cpu.attr,
+	NULL
+};
+
+static const struct attribute_group preferred_cpu_attr_group = {
+	.attrs = preferred_cpu_attrs,
+};
+#endif /* CONFIG_PREFERRED_CPU */
+
 #ifdef CONFIG_CRASH_DUMP
 #include <linux/kexec.h>
 
@@ -191,6 +258,9 @@ static const struct attribute_group crash_note_cpu_attr_group = {
 #endif
 
 static const struct attribute_group *common_cpu_attr_groups[] = {
+#ifdef CONFIG_PREFERRED_CPU
+	&preferred_cpu_attr_group,
+#endif
 #ifdef CONFIG_CRASH_DUMP
 	&crash_note_cpu_attr_group,
 #endif
@@ -198,6 +268,9 @@ static const struct attribute_group *common_cpu_attr_groups[] = {
 };
 
 static const struct attribute_group *hotplugable_cpu_attr_groups[] = {
+#ifdef CONFIG_PREFERRED_CPU
+	&preferred_cpu_attr_group,
+#endif
 #ifdef CONFIG_CRASH_DUMP
 	&crash_note_cpu_attr_group,
 #endif
diff --git a/kernel/Kconfig.preempt b/kernel/Kconfig.preempt
index ffd2cb2a4d69..b62ab3ec8056 100644
--- a/kernel/Kconfig.preempt
+++ b/kernel/Kconfig.preempt
@@ -196,5 +196,15 @@ config SCHED_CLASS_EXT
 	    https://github.com/sched-ext/scx
 
 config PREFERRED_CPU
-	bool
+	bool "Preferred CPU scheduling"
 	depends on SMP && HAVE_CPUTIME_STEAL
+	help
+	  Let userspace or a kernel governor such as the steal governor
+	  select preferred CPUs for fair task placement. Non-preferred
+	  CPUs remain online and can still run tasks if required by
+	  their affinity.
+
+	  See Documentation/ABI/testing/sysfs-devices-system-cpu for
+	  the per-CPU preferred sysfs attribute.
+
+	  If unsure, say N.
-- 
2.53.0

