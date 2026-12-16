Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797393889;
	b=Oa5AmsedZMC+FW+HJbq78PCm5hG23ZzZpGC+GU40smQlvATRrH6+gTXPcLMeVql0xJ5m
	 vNNPuYsUmIXDYtwGbxxg69880M5dAoJt40an9gG8cN83CzewQZYAR8URE03WZhVDYW2fI
	 ssnROJDcmSo3cAZzl6tKJnoydAo0FViTbmm+iA+elevh5YspDVXKxyHOMsBdIIafylM6U
	 0jLU23rIQKbq58GN7sHShMfsHdjD7EHsbRbaT3WrvbR6giE3kYul9wiT1M0ftJi+hA4cK
	 n3Aq5//L2+1ZJdToEMAy/m+fxLAxsZ3njMpQdjlk4hdiMPAjrE31VwfKtti55tFLYwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393889;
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
	bh=tmpXpCLQf3d3/9L2QTCiOoKqjzo9wEM8/VeXZsEpwYY=;
	b=f5IpTzHKSs4MvXIvVX/rDpNYzswWxE4B3hs25Nn1pza57/k6WMKPoWY/E2zLBHFDioUw
	 chSc+J0TGMEIJayUi8H3l65VqH30We65T9Qu3t0/mAmpPbadVqFpMNDS1kZT3EKW+3cNn
	 ZtaR0K15APqoEuhuX/wQaxwQe7cFrJrKQafQyJKxFi3X/dQ3EBZ7EAk7qFJYpiYXsS143
	 QlwzM7gcSKpzjza7qM5ROOi3mwmPOpO2sw0WQ6CheTI4lahFBysz6Q4Ir0rGLzY0AWLVe
	 8YATlUZ9Y1BNrw1e+5JSQIWX7S5BfKJYsCAcEBNHEfPy8QeN1ve+9OE2OCx8IXxwljA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XD2uQYzS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.36
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012036.outbound.protection.outlook.com [52.101.48.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB36E606A33E;
	Wed, 16 Dec 2026 04:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB36E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=XD2uQYzS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R7L0gRNCEv66c07MMMHOP6Evpy20bpJjkNoz/JZBtGjgFLEAS1BH2Mdbd7h5PgVo2pElTbVCrTkNYbTivyKjCWLqVeTnvpd+XEy02/aJfm8F7abA36jwcCoXS4kj0wwGRxwzMyRf34tFgbtIC1JV2aEfxEyClHbTOgnowCsczvI+828N1IINGdgQisI7XySaUeTDAcEsjenNP+VGtwtGx94+xmKelvDNdP7vmJMxwuKFkekcOq8BuggkjLqLdxIEk1BDFc9QPzS4vumFmBTZXXU6/91r9kQwt3IsSgPHfa9gt3x/a5ZzrkCP6pYFQ7yRWLNhHzBCTTpcq9g7C14OJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tmpXpCLQf3d3/9L2QTCiOoKqjzo9wEM8/VeXZsEpwYY=;
 b=kv3IZCDap3J4XR+6O3MCN4LtJarOHGTcwdap2fMK46Of9AVwmt12a0zyXQVx+MSiC7hf6GTWXWozabYpOJ1lwA2CIzujaQ6TqAniUEFoEoKn1ei1252MroYILNGGuNNLF9ioibIsGEoGlO/ubLpBcWpgGnKCUKpVOa5DFM5JmeVCHLRn4higBy2610EJPpY2RrpGpALoCDeVqhlv/FFS+mNGw7w59amc5i+UsH1cytxedjzsRAJtlsdpheFLUpMef6sIapYkjwFHNj5W9/vHoDcSmpLaYW0I9fdAA4e5oq+GOkjjlL5WCRZ36IK5h6hT5CLwhBOHhuewLbxy9hoOKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tmpXpCLQf3d3/9L2QTCiOoKqjzo9wEM8/VeXZsEpwYY=;
 b=XD2uQYzSvA7vkyAjKKgaRGt+jvJ3fUJR3GSnsZvn1hWZQSUu8Jgj8VbSAiOvOX3bAke4w9KmEu0NParK+7OyTSC/uciEmGr9NL+3sRzb+OU+98G7XHU+hORUA7NupEDPavhedRAKpvSF4nqiDnIfNtL85Qlb/QYdnYTuPXLJWr3xUSn04/Ll9zok4gU6oEKM0X2mpoExKFAZtUp2ahSJAlA8o8skec7s61nPWeQpMoAkEaFtE5QS/E5vq20MDsDlYCYmXlb0eFE2buaJry6rJObSZCbYlKZmHX1ievnNx1bKzU1kYQ4J3GDZkiRZT3ZIZIeZLDqMPx12fy//MUvJ1A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by DS0PR12MB7583.namprd12.prod.outlook.com (2603:10b6:8:13f::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 04:04:40 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%5]) with mapi id 15.21.0709.014; Wed, 16 Dec 2026
 04:04:40 +0000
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
Subject: [PATCH v2 4/5] sched: decouple preferred CPU policies from steal-time accounting
Date: Tue, 15 Dec 2026 23:04:26 -0500
Message-ID: <20261216040428.1945148-5-ynorov@nvidia.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216040428.1945148-1-ynorov@nvidia.com>
References: <20261216040428.1945148-1-ynorov@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BN9PR03CA0624.namprd03.prod.outlook.com
 (2603:10b6:408:106::29) To SN6PR12MB2814.namprd12.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: be510823-4a00-42fa-440c-08df5b29b4d7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|376014|7416014|10070799003|366016|22082099003|18002099003|261021123027099003|10067099003|261026140227099003|261028144727099003|261102123227099003|261021121427099003|261022075727099003|261026121527099003|261022105027099003|261009223027099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	HR+tRUCMDcVkvT/BiUmZUEsaUuZnN3FxwaJa3sBxeSeIaAbAnWbHXyeOdlEL//5dMosGCftraBjIPPoxZbqqvnPunvgdfMd747/rijpL8zQLR0Ob3v68j8M9gYYH/7ZN4xNLuwckV1URyw+Qt+vwOYyBqyW3NqMdHNuZSZ+Ywkn4Yx9F9DSC4HqEKJqjj2AtRYKBsXRL+ls3vF9I4FtVNb8MvpYSq3JFeyhsOV8kjhZqnrQYK8QdsTeBTebYongLIUelZNodtcldeOPyn/2ZLVcPMfB1ga2xEMzJSAnhZp0JwAsDxpH9mrV6xQskAotIedayetJ4ObbTR0aISLGy/afSLK7UWTsuWtO9PiYtu4vBCnyKoTmAXG2bj9OAIFuRnnBilVTPAeZKIYn85ki8FE0tiEZvhm7lWJUhN6qYcfn3xtuWhslRGEqX85rjdx48ctAX2HWbsEfbxJ4EiqoznF5hQ+pKXIt3AuwgOtrrwsdFtRcLfzKnLoigdJDGZJhoFvzJR/uRs+KxLALQd99OSvh5xGrA+8wAxtDjVGY5DNv1LIFu1D/iFc5OBgi9Yuf4T4YCHGQmKwDdXjBE3cyDQ4bpPW2DYaD/S1LJmFLKm+3uCGjWbObi6kX2xmLgi/MeYfF2L3JWfg3nrBL6Om9MhCsxX9QQ0WgwQgMmlt12kKU=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(376014)(7416014)(10070799003)(366016)(22082099003)(18002099003)(261021123027099003)(10067099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022075727099003)(261026121527099003)(261022105027099003)(261009223027099003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?V9AT3tmmHv/fC3KPHSgS+LE/C/To6VTVG+6dlQMnxyauKUeS6N/0XlIZ4pK6?=
 =?us-ascii?Q?xplozTi2sSszhjPNNxkAzxrCprElKx9G/oHjYDHiRd/CjTXHIJwTWZZwOJWX?=
 =?us-ascii?Q?qKJPMVTPv61uAorfNtV1DfPfkfqeSWOmzWdYBaW46XVyTXtcI5HC8kWcir5J?=
 =?us-ascii?Q?uzLMXyifFitBKJarmbkenjZlHRjAG7dtCeOHlvJgZ2XLw7YPDFO+fLNfVbLM?=
 =?us-ascii?Q?PayMdlGRyUKUY43pN7COOk3M5reTHnlNHRYLB1stLbppZZ8ynC/nvNQsq/4d?=
 =?us-ascii?Q?yYnL/RQlMaM5tGsP2YtDJmrPaK1fqV7tbAFug3fyto8AWeNm7Kjos0fwRE71?=
 =?us-ascii?Q?+2Tm1WIglmVFOZoZDP23NiyHn8wiXf0yAxohv0buDbGyBAKPwxyiZ82z7fr3?=
 =?us-ascii?Q?gZstGrvy4VtXKcQzIkLbF/UYEhVyMftGeTsevBW/nkWb1Dv7C4LiyliwCl3s?=
 =?us-ascii?Q?oEGnG1EA0RcGZHU+2M7P0P7yrismB9RjAvBA2jSnRabBTJ2wf4ujHkpxxRYX?=
 =?us-ascii?Q?bNLWZZnvOwQ0qxx9Bt9VtucMJ09fvEok1Y2aRcEE+CXyz0/aAdzgV1dZTVDx?=
 =?us-ascii?Q?oPNPWl6WgWUl2y0j3pOw1L5HSRPWkp+ja0hq4DUdY86O09UELBQsnENnTSYy?=
 =?us-ascii?Q?i0ljhfRdhWp5VxNWnByRxO43p6sjmQWsea9cH3qfYf2rQMKiFQl4KKf4wEin?=
 =?us-ascii?Q?GjvTXNVFn732u9S0oIfVGsYw0XrxMo+eQYVYmq20mLYtP+t0wrTmcT30AfWd?=
 =?us-ascii?Q?Xq+YymZqVtJ/ow53geeyJXAukYQu3SXSAiS1JBPz1rVdFE7lV0FD07FWWGn2?=
 =?us-ascii?Q?D6I4cpL9abdj5SFAnQdP94eG07+Y86xf5cYS3hD3ZMkzjQbEXBdn+MKmO2/k?=
 =?us-ascii?Q?2fggSpKbGrv0/2V946CM4fRm6n8he9xW+DCx+R0CnslvfNFO70C4VsA/ZJWa?=
 =?us-ascii?Q?VWBh21O2r/sWX2Rjpo1JUH3PtDyOVX8Ba/xbN2wp3WicpYOa9DjNfgjH+mBF?=
 =?us-ascii?Q?G/Eik9Waq0hQKSLJOUJUku61GRleM9D2iBqXOpQlonI1ztqoKkwYJlLe7dHg?=
 =?us-ascii?Q?6v1pYaNmreO/u9DHHVLDuiZ/YliE8zu+m3ewIv3jUY9nGd5pAbJf1saWUgc9?=
 =?us-ascii?Q?WwRq9Kh9kj/sC/26RLXWhsVw/ACc06Fl6XlLGxfkrWwnSlQW1ZyNn3Sj+W5x?=
 =?us-ascii?Q?l9ObBsQcNb7bqFRUnQA62rEr9cI9i9R3BwyiFEzsxCd5IBb9qYe4iAck1gqA?=
 =?us-ascii?Q?+4yhwKpcvUsWJPTFHDtPGNYxFD8TIm1Yv+dWDmpvYHQxBBlnj5uOMikZl/Ps?=
 =?us-ascii?Q?oVE/BBiR9bGR/LtUp15vtaz8/VL2Q9oG1veqS97xOqxzjUrOLTTs4boajkMv?=
 =?us-ascii?Q?ZksfZ6ntSEzFYjAMk8l5E7Iad+ChRVaEeB51fJmmzOHvowuh1lkYLZ88tWR1?=
 =?us-ascii?Q?miVyhUCbB5629MPNy3iAejIGW7dW0XYUo8g7dwIPOxrcKGYmWQY7N/rlh+Iw?=
 =?us-ascii?Q?eqkmhW67tFQZPy7JDlV6fkQ64qRzXH+fJ7F3PgCKWX2GHA/on57A8rmCXFCh?=
 =?us-ascii?Q?ghOWgCRroe+TIJcIZpCpV1m9EFXoBtmUGUWMMcxcuUWOrhGDv5yFgnlnHypE?=
 =?us-ascii?Q?CHCRpSpfDfbJayBMxxmGYpLYJYKZMVTzvQWDnswIMqgNFetzz5IU/jOeLPJ6?=
 =?us-ascii?Q?45ZG1GxKHS3xyz/2j9vRDPVIKycm1wCZ4VDxImnmw/PekUa+sHxU6aT3Q7eS?=
 =?us-ascii?Q?7BIE53bBFHnYJrhirlsQgZX+y36TDN1zWcikUaFY93KgoMGQxF6w?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: be510823-4a00-42fa-440c-08df5b29b4d7
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 04:04:40.0096
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kWAwyFGRmjwsU3Un+htGyCKu6+IBtFdIQkXSlO5ufXw78jX8B1s7oNFRekoXl8VpBFVNDTK8t9KhY151T0i7Iw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB7583

Scheduling on a preferred subset of active CPUs is useful beyond
paravirtualized environments.

For example, thermald can reduce the preferred CPU set as temperature
rises and restore it as the system cools, allowing fair tasks to
concentrate on fewer CPUs without changing their affinity or taking
CPUs offline.

Signed-off-by: Yury Norov <ynorov@nvidia.com>
---
 Documentation/ABI/testing/sysfs-devices-system-cpu | 8 +-------
 kernel/Kconfig.preempt                             | 2 +-
 2 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/Documentation/ABI/testing/sysfs-devices-system-cpu b/Documentation/ABI/testing/sysfs-devices-system-cpu
index 6a9da3ee1093..e67d54b7c94e 100644
--- a/Documentation/ABI/testing/sysfs-devices-system-cpu
+++ b/Documentation/ABI/testing/sysfs-devices-system-cpu
@@ -821,13 +821,7 @@ What:		/sys/devices/system/cpu/preferred
 Date:		Sep 2026
 Contact:	Linux kernel mailing list <linux-kernel@vger.kernel.org>
 Description:
-		(RO) the list of preferred CPUs applicable in
-		paravirtualized environments.
-
-		The steal governor driver dynamically adjusts this mask
-		based on observed steal time. Scheduling tasks on
-		CPUs outside of this list may lead to performance
-		degradations due to underlying physical CPU contention.
+		(RO) the list of CPUs preferred for fair task placement.
 
 		See Documentation/scheduler/sched-paravirt.rst for more details.
 
diff --git a/kernel/Kconfig.preempt b/kernel/Kconfig.preempt
index b62ab3ec8056..dc4fce91bfea 100644
--- a/kernel/Kconfig.preempt
+++ b/kernel/Kconfig.preempt
@@ -197,7 +197,7 @@ config SCHED_CLASS_EXT
 
 config PREFERRED_CPU
 	bool "Preferred CPU scheduling"
-	depends on SMP && HAVE_CPUTIME_STEAL
+	depends on SMP
 	help
 	  Let userspace or a kernel governor such as the steal governor
 	  select preferred CPUs for fair task placement. Non-preferred
-- 
2.53.0

