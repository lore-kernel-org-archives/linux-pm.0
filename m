Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797393883;
	b=T4SeCrvzNwCF60gtvlnnqVkGpQmevz3LVdNocikIwvRZ4L1Wp5+hni4lC6G1pwkZY1oi
	 1c3D6AqB5eOSDMVeeKMkX/Z2t5r5WGvB7sLOImBnKmoqojFDu1rYU9gLStq/PdXty1LUz
	 jtJVr/BEl7JPVkF8tFpe9K0A3sIDRi5pqnap3wTX57qUpBLTKdkzszqWuQXQvOj0HEp5R
	 dig5QrZnVNXJSg1eoOlJovAipvrFTrhKFgdMw3U78rvkEqUqHUWk8OEQxNtMRobX+XfYM
	 jKhsEtJTOTdTlKc95MdrF+Hp05Z7y/xDBy1hfTtVldmThBGXvgdZTX+KdkXQKcCb3Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393883;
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
	bh=cNNYw9LB5UJG7g0CfvPmNwye3nhLbvXPjex0ZnKx/+0=;
	b=GG1R7J2CzB+8YGsB1WHYFAgwpZXYucVhP4sj1bqBCCJuRgoEhfeLrbxjHD3XzzeWl2NH
	 HqnH+ocVKXjWovzNFfjSJX0+2x80dEupSBsiTqSjDUC0saQthY4CSwsXegn12YXDpYSei
	 sJVd8ZRNVFiuYidYTGRYJF53tY9sMXgP8cTzPYvssKaRe/mC9obDckr0y3MBYlnJMxqd6
	 OBGwSFigap6lTKlltizftldZHkmxUWEfiy05zaJ6+cUWRicfRbdn9+H1/TSctdmfDKzfU
	 RnGstxWserhiZvCLuM1+PklZCAVo6MCk9OT5nLDI1CpliNFXrnGnWEEHOB2fhoDZ6xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LqExw2Kq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.61.16
Received: from DM1PR04CU001.outbound.protection.outlook.com (mail-centralusazon11010016.outbound.protection.outlook.com [52.101.61.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4246B606A337;
	Wed, 16 Dec 2026 04:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4246B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LqExw2Kq
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Enltjv0BFGypr44LXMkAbQCqELgYNIC4kJuoPaZzeGPxU0SA51ADzEkCUByYtZm80F/Su03SLGpDLh5Sp97EdEgnkOVH0OhUaNThIInSswmEg3aRZRwoeZMxR6C+i3r3JzCJCXqdp/xeUKriTpVSaWkEFadUhW8Bns5PLGrvES3/9PO/A7ESc71mBH6NMp1vfFQPxHBLu11nCrLSV4PrYGZRGDLAxwCu0lkcQSHKgdxGOIkLctuJGF/ZXJpH5yOcsB16rM+jEj4X4j4sJaOh1gyCA3Wx3L7EJH+9qHL/VgYT23EFD18Cxt34IshhqIIR1fV2tpnIk9x9Z1yZLvk3GA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cNNYw9LB5UJG7g0CfvPmNwye3nhLbvXPjex0ZnKx/+0=;
 b=dpEjtTXudFvRc7jntr20V5PIQR41EKPffkXSw6f/06dZV/e0JvDz7k+1jqt4tMfMNAsNOZQOEm9b1Y/9Q6hnLB4TC1b/TShDZ08XuoM9ybgWKGjl2cE45d/9Q4fE0hOT2DOC4D0+eeZ6zoSXf7UrHcPNHjsIEKkAQCChEKib73ocsWVztxcr8GZxHfsU0YMo59146EVYpZ6sb+fZQy9jh1l3+mtqmne4CAl8AHO4GvRA4dcxRZVfGcgali+3iBdWWis7MMkPISrZSd3XZxkUfsKbZ0A5NK8000rXp03hen91LwuavPXrsATXaFc0LlpdtejsBdT260eIPAXmxQsHYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cNNYw9LB5UJG7g0CfvPmNwye3nhLbvXPjex0ZnKx/+0=;
 b=LqExw2KqBdS4TPL0JuL3pOqB1jTNxw3YoYdQLPjmjGjWA/vX36RlXGbGcfnKbUujbz7r+8qzPbXwyAx5BaT4ZpBilORtvmSPEF5gMlVayvXs7aa1Q9uZo+yzpIRY7GO4mN88m6yn2OVVMd14IjvZIZgBFZSWt2rPaGrektsCgmAkipYtphJlnfZ9BGrb23sHVx/jCUZpyplVuM73LBepUBWG4ItJmDne5wgR0puH/oYk4fb+SK9/h1QvPtodG2HKI62KZ7QmHZq/65Z7mJekkmOKmgSEN5RGdmpSc1ffiax2/z/0SNRvMJU2w92FmDq8ukrowgXO1Eub+hFpgPiwHA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by DS0PR12MB7583.namprd12.prod.outlook.com (2603:10b6:8:13f::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 04:04:35 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%5]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 04:04:35 +0000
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
Subject: [PATCH v2 2/5] cpu: make preferred CPU policy writers mutually exclusive
Date: Tue, 15 Dec 2026 23:04:24 -0500
Message-ID: <20261216040428.1945148-3-ynorov@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216040428.1945148-1-ynorov@nvidia.com>
References: <20261216040428.1945148-1-ynorov@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BN9PR03CA0142.namprd03.prod.outlook.com
 (2603:10b6:408:fe::27) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: d0e35f2a-37b8-47c7-0f00-08df5b29b25e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|7416014|10070799003|366016|22082099003|18002099003|261021123027099003|10067099003|261026140227099003|261028144727099003|261102123227099003|261021121427099003|261022075727099003|261026121527099003|261022105027099003|261102130727099003|261009223027099003|11063799006|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	0p1aH7FL7MU+FA8gJEJAcbh5Hxz828+GYIihD38MV6Vn6DJLbx8HHvADzc45jsRhhWu9cE0Fg3GQNk1GdukyS5WiZ7IBwmlwQsCM4kGYWtuHrHsLOrSUVoKhwSossQYh1G7ArVShmJRzwmuyDwambJzkJ4BwU71lL9QsGIwr2ko3/hAVQtwhXzNRudz59o6fHQbesLl+r9k5LWfGm43wEMBsNsNLVmllBRRU40VJcdV98P2ovzTeMvTyb6/W4J+u7X3ightO+7VTo043OLSyT1Az4Q1qMSNXicOersjDKXUVmXTGDyAFk9RkWMcUYwZUsCRc7UnC9qOU/lwX3RPFyX7FqnW8Tze24fGuT4RVdesW/bcMM/BYPHawBVSADgJOxFPD5/GW6kzb2nEs6vxoen1GW0hOj9kMV3QdMwJL02NQbAHdOEGzXeS665BU1XMiwIJm8QU9yFwSFNFH+d4Q5BWrK4LXhgcV2vpBDM8FMX41n07hYZfx3o/oSbUbe7JkF5dLwt50PD/vBaSx3QGDWB8bX1w57zNzOqIPbfgrpuQkf9fdRTGNiGGR33sbFouz7WKJL9A6y3By+BinFDMn2E8VDB1G8zhEZ8t3RvKF8vqIo+cH4e635ClJLha3TP5ZbYXdm0UtsLE0nbWImW792Y4bvD6lPomRQrSv6ZpsAk8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(10070799003)(366016)(22082099003)(18002099003)(261021123027099003)(10067099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022075727099003)(261026121527099003)(261022105027099003)(261102130727099003)(261009223027099003)(11063799006)(56012099006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?812Gdd23EtTW5yGfpnIALsv8cI+TPmBvyDpAihQ2l8J4SEQ44fYp19XFCCKl?=
 =?us-ascii?Q?7v8bxRfuGrJjWwHgDR9YELmcdpo76PFFR1/LN6pGTSxURdRgt/gV+Q7Ov4Yi?=
 =?us-ascii?Q?Z08t0CQvY9m1UIJppZt/EayMruiqVx2Xpjp+l7llcFm4LBQ5nu+8sv0cYKXH?=
 =?us-ascii?Q?Jsn2B5DaBLZV69ZmWuJXxfup8mLVpkVJhyDgZ0CHDrawiMx1+1smKYCuP4of?=
 =?us-ascii?Q?o4xr+J5ZP1US7x4tBGOPf1I4v0XXaho6muc5tKrcZr0G81Zl7+GD4fGL43Se?=
 =?us-ascii?Q?Gd1tT16VYT3qMFYGlJPWoocwf0XZGf1lOy4vpnGWRj840NV06Sq0LILnHnz3?=
 =?us-ascii?Q?8hqqbCudlvP1NieX/ri1Z9VDnhWY64tLqSB7pfKtrVoxFhYIQ9zcizlRXiUv?=
 =?us-ascii?Q?jKvVeB+uAug5YK2nOg3mpJV20RPf4ojGH51JBCR/gfQ7jaPdoYhUd8CmrTpG?=
 =?us-ascii?Q?r+uqTv7lSOfduUlgz4oMzqKa2d312S0XhC2eQewtlQ89G9bSUQpGazkSTJs6?=
 =?us-ascii?Q?hVzCq17hlBgW9pODAUNsYR25JjXNY/4YjcUrfEF+3a56nTR3KTPWSCYlSWia?=
 =?us-ascii?Q?Tu9mss8fEkRjUgREsg/y/x6mqp0NtGvjKeT7SJ0lZ2+Tz6k8x9CSl3ls+mPn?=
 =?us-ascii?Q?6MX4JRhIbhw4GB/iHgOmUYDfCltbj6xMfGRlk9kEzBOnMzm1NRqo07j9JZOo?=
 =?us-ascii?Q?aJThCw7wne4Ga646z+d20PP5Q5/gvYSWIdKlhpX/1zl8mlffoF758we67qsm?=
 =?us-ascii?Q?EB/K6h2iWoKl2X6DltjQY/ttq4I+ZQW3PxQL8zzp15eqaPfwcRwZDSbDvMZU?=
 =?us-ascii?Q?Djvow4KlPGLO2F0re4YDoyafgvhntZmB6nPhn7UkJ3QWHlDym9Fstx/5jSaN?=
 =?us-ascii?Q?5nSTMlpNyobYhoFJ+cDrD7DVEyAWPviUf45DWfm9JqIP0VpleAL2iK2kol5L?=
 =?us-ascii?Q?F76jZaxDQtAcBy2z2no55cYPiOcwPwqhfLBgOqXhy7iaUYaRW4aLxWGCABDO?=
 =?us-ascii?Q?Zz7M/7n/dPbLLUAyo6mXGmcFyPy8xwGRPCFKnyj5on958w7cTgUZ8qeqo+/L?=
 =?us-ascii?Q?k7Lq16/qs7PVzKfikzA82nws45iNW6HmvnidxDOioh9gBGAusvcf8Gkg7xLI?=
 =?us-ascii?Q?p79Ovor9/NOb9ZEInI/ct0JqeRZ0BzFaHh27kl1gIA9QiPpUcS6L+vggE6sV?=
 =?us-ascii?Q?IjzEGh7siQcmuVrjEKBZ3lN/ri9OR7/SEAO2HApv7G3Y+8K1OQXJYBeUm4aN?=
 =?us-ascii?Q?gKHUYFGKcbRZrBUx05zeBBda7Sr8nqUEk9nUf83/LdzxG8scSGhQBuskWhx6?=
 =?us-ascii?Q?ndumtMTu19QSBnXzkmr76FPsrnKDu161BeZgnNr/me8HoVt0vmV8TYMz6khb?=
 =?us-ascii?Q?2LGtkWl8JcCRszat0mysOwzh5kyJvc1IC54VkfpKuPrPnmWuSx2+B0bWsNX2?=
 =?us-ascii?Q?cK6DAL3BxUsuKLUagdNuWgAfKS1Lxp0efxW3QEgwUMOrJmtAChfxvDgTSrBO?=
 =?us-ascii?Q?U92d8+Ml2Dy16S6JUFfBwV4wfi0q+a2rTA9VxGHaLlVRN5esFHKNgTSxbBzE?=
 =?us-ascii?Q?K+qLzMTjMJ/l5s1V9/++a5eI9y45Z29cTb7QGYJbO9uPBaBiU9/myN6Zmsts?=
 =?us-ascii?Q?U2K4ekv6wfjvMjJq169vR0JZC8qRFv9iEwPExwnOW7q2z1FRtLo7M+Dsb/oc?=
 =?us-ascii?Q?mNvaCjAX7jTcbTMrx5N89CBcBzM8D3q2Mzv6oQmidMyykvIGl1kh0XZHht+l?=
 =?us-ascii?Q?BO2BqksEAoBi4QTuJg3l5h3Io0NFo2rRT5BAn9QTl8wU+ueNOtXk?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d0e35f2a-37b8-47c7-0f00-08df5b29b25e
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:04:35.6858
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sRW7gt5LM007Eoty26Dv1GN2R1k9kotKvFM/DC9tEIAWg/3aR/1TinmhW2pYTDn5MFUwxaf84AoYUrKzrsSRuQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7583

The upcoming writable sysfs interface introduces another source of
preferred CPU mask updates. Serializing individual updates prevents
concurrent modifications but still allows independent policies to
override each other's decisions.

Allow a kernel governor to claim exclusive ownership of the preferred
mask for its lifetime. This allows the sysfs interface to reject
userspace updates while a kernel governor is active and prevents
other kernel governors from claiming the same mask.

Suggested-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Yury Norov <ynorov@nvidia.com>
---
 drivers/virt/steal_governor.c | 13 ++++---
 include/linux/cpumask.h       |  8 +++++
 lib/cpumask.c                 | 67 +++++++++++++++++++++++++++++++++++
 3 files changed, 83 insertions(+), 5 deletions(-)

diff --git a/drivers/virt/steal_governor.c b/drivers/virt/steal_governor.c
index b11576e17c4f..665f2e73f41f 100644
--- a/drivers/virt/steal_governor.c
+++ b/drivers/virt/steal_governor.c
@@ -284,6 +284,10 @@ static int __init steal_governor_init(void)
 	}
 
 	INIT_DELAYED_WORK(&sg_ctx.work, steal_governor_loop);
+	ret = claim_preferred_cpumask(&sg_ctx);
+	if (ret)
+		return ret;
+
 	/* Lock to prevent unobserved hotplug event during setup. */
 	scoped_guard(cpus_read_lock) {
 		sg_ctx.steal = get_system_steal_time();
@@ -294,8 +298,10 @@ static int __init steal_governor_init(void)
 							 hotplug_callback,
 							 hotplug_callback);
 	}
-	if (ret < 0)
+	if (ret < 0) {
+		release_preferred_cpumask(&sg_ctx);
 		return ret;
+	}
 	sg_ctx.hp_state = ret;
 
 	schedule_delayed_work(&sg_ctx.work, sg_ctx.delay);
@@ -309,10 +315,7 @@ static void __exit steal_governor_exit(void)
 {
 	disable_delayed_work_sync(&sg_ctx.work);
 	cpuhp_remove_state_nocalls(sg_ctx.hp_state);
-	guard(cpus_read_lock)();
-	guard(mutex)(&cpu_preferred_mutex);
-
-	reset_preferred_cpumask();
+	release_preferred_cpumask(&sg_ctx);
 	pr_info("disabled\n");
 }
 
diff --git a/include/linux/cpumask.h b/include/linux/cpumask.h
index 1817d74399eb..8b2b6e40ab35 100644
--- a/include/linux/cpumask.h
+++ b/include/linux/cpumask.h
@@ -132,6 +132,14 @@ extern struct cpumask __cpu_preferred_mask;
  * cpu_preferred_mutex.
  */
 extern struct mutex cpu_preferred_mutex;
+
+/*
+ * Drivers must claim exclusive ownership of cpu_preferred_mask
+ * for the whole period of operation.
+ */
+int claim_preferred_cpumask(const void *owner);
+void release_preferred_cpumask(const void *owner);
+bool preferred_cpumask_claimed(void);
 #else
 #define __cpu_preferred_mask __cpu_active_mask
 #endif
diff --git a/lib/cpumask.c b/lib/cpumask.c
index 06b9f3fd8fa0..c27b8534a938 100644
--- a/lib/cpumask.c
+++ b/lib/cpumask.c
@@ -3,6 +3,7 @@
 #include <linux/kernel.h>
 #include <linux/bitops.h>
 #include <linux/cpumask.h>
+#include <linux/cpuhplock.h>
 #include <linux/export.h>
 #include <linux/memblock.h>
 #include <linux/mutex.h>
@@ -171,4 +172,70 @@ EXPORT_SYMBOL(cpumask_any_distribute);
 #ifdef CONFIG_PREFERRED_CPU
 DEFINE_MUTEX(cpu_preferred_mutex);
 EXPORT_SYMBOL_GPL(cpu_preferred_mutex);
+
+static const void *preferred_cpumask_owner;
+
+/**
+ * preferred_cpumask_claimed - check whether the preferred mask is claimed
+ *
+ * Context: Caller must hold cpu_preferred_mutex.
+ *
+ * Return: true if a kernel governor owns the mask, false otherwise.
+ */
+bool preferred_cpumask_claimed(void)
+{
+	lockdep_assert_held(&cpu_preferred_mutex);
+
+	return preferred_cpumask_owner != NULL;
+}
+
+/**
+ * claim_preferred_cpumask - acquire exclusive preferred CPU policy ownership
+ * @owner: non-NULL identity that remains valid until ownership is released
+ *
+ * Call before starting policy work, normally on module init.
+ *
+ * Context: Process context. Acquires cpus_read_lock() and
+ * cpu_preferred_mutex internally.
+ *
+ * Return: 0 on success, -EBUSY if claimed, or -EINVAL for a NULL identity.
+ */
+int claim_preferred_cpumask(const void *owner)
+{
+	if (!owner)
+		return -EINVAL;
+
+	guard(cpus_read_lock)();
+	guard(mutex)(&cpu_preferred_mutex);
+
+	if (preferred_cpumask_claimed())
+		return -EBUSY;
+
+	preferred_cpumask_owner = owner;
+	reset_preferred_cpumask();
+	return 0;
+}
+EXPORT_SYMBOL_GPL(claim_preferred_cpumask);
+
+/**
+ * release_preferred_cpumask - release exclusive preferred CPU policy ownership
+ * @owner: identity used to claim ownership
+ *
+ * Call after stopping policy work, normally on module exit.
+ *
+ * Context: Process context. Acquires cpus_read_lock() and
+ * cpu_preferred_mutex internally.
+ */
+void release_preferred_cpumask(const void *owner)
+{
+	guard(cpus_read_lock)();
+	guard(mutex)(&cpu_preferred_mutex);
+
+	if (WARN_ON_ONCE(!owner || preferred_cpumask_owner != owner))
+		return;
+
+	reset_preferred_cpumask();
+	preferred_cpumask_owner = NULL;
+}
+EXPORT_SYMBOL_GPL(release_preferred_cpumask);
 #endif
-- 
2.53.0

