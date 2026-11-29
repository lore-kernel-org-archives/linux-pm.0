Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.254.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795952001;
	b=SNEy7V+vafdwL1qwqqbJ08fUalE6wMkxYopQoTxPBKBntlUnl4bN/lsu6jrZCUOhsBLz
	 mrmN0CXP8zrCgB2+W+Y875duDGlL5dPsyr7o3hGhcLUE0C3iDKOwwMgHfEUTuiwVm1Jjq
	 5rxZxxbZ57iD1MgnnREkG2C2wW8K+TA9KMq8BjzjtY59yLfoZMkST8kL62slnlR/TDRHf
	 vbx7xM5h6HuuUY/ANdrMcldmOvT9iZWr/mIDF3v/OXxjWV4G6gfY6pv9cfkFaQSTUy7ae
	 +TXff698sHGj/4PupJzhX+nEIflk1Tjcqd5NYjhPSz274Xh/Mzhu6/ejYxT0X10MwGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795952001;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-ms-publictraffictype:
	 x-ms-traffictypediagnostic:x-ms-office365-filtering-correlation-id:
	 x-ld-processed:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:
	 x-ms-exchange-antispam-messagedata-1:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Reason;
	bh=1cfEUmRF30wUIfWlMAy0c00BXuR0DZVaX3JZECezj7Y=;
	b=bl5v+Qvw5eucKjC+k3vTPA+Gdy0Tuo1dZ1WKwB0CqhLrM9GDSvvpQcHsOC2JO9+M/EKm
	 zVKTBXI0K3NWrBKRFMGttjoO1oRRiHySHNOQ3K0qlT3DBDk5hWRNC0o4ciJ3w3xuM/riX
	 WAnDssL9t4L9rVMVP6WVQYxGBe3yNPfy3291gkCQ4tVXmkV6YbqWDL06QnpBCYcGVsJ2+
	 /ltOg7dyERC9h52T3QBlEPK1tsyXUGrO+GjdMxiaMSlyP1FhWiIwpPpqqHo4E+YDgM9Xi
	 RbjGOZLB7mkkEH/CMBoDuOFjAAxr50qeuLqD4QTIyl4Bo9IX5BHirlwnQ8xvWDy3aGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mbzuai.ac.ae;
	spf=pass smtp.mailfrom=mbzuai.ac.ae;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=gUsazkhh;
	dkim=pass header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=0yPRfoRR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=66.159.254.51
Received: from mx18-00a35602.pphosted.com (mx18-00a35602.pphosted.com [66.159.254.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E872B606A31C
	for <linux-pm@vger.kernel.org>; Sun, 29 Nov 2026 11:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E872B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mbzuai.ac.ae
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=sel1 header.b=gUsazkhh;
	dkim=pass (1024-bit key, unprotected) header.d=mbzuai.ac.ae header.i=@mbzuai.ac.ae header.a=rsa-sha256 header.s=selector1 header.b=0yPRfoRR
Received: from pps.filterd (m0510868.ppops.net [127.0.0.1])
	by mx18-00a35602.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6ATBUtip2499714;
	Sun, 29 Nov 2026 15:32:58 +0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae; h=
	cc:content-id:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	sel1; bh=1cfEUmRF30wUIfWlMAy0c00BXuR0DZVaX3JZECezj7Y=; b=gUsazkh
	hdha655BZOnVgZfZcxmPb06ow7jsxcVERySBis/KSRMqcIfD6rWgL4mUQZ4V1ehE
	jZ6JYPPXjJSJAJ+ovVMu76J3X9P71Jy1NGmtaU+1Lrj3kFGT+bubEuPVmI2FIkuY
	1g9xGO/df8b0Y/NYPnvU4/RJhO4KobmI0XAjpsIogOXEZn93dpIVVrqqfNr7qTvW
	5/MiP4vtjwKveJY1Vsa+iMDYoeuXZdmQW35EFuYAUvIuLp8487igA9TZHB1HNaoL
	5hP7vmnXnuV+BHhApqeYUPE3mQHiZb7Dsxy/0yrZf7xjRQAd5g7pGXKOE+mg7+Ym
	ShpDuhK00oMnQYw==
Received: from dx2p273cu003.outbound.protection.outlook.com (mail-uaenorthazon11022092.outbound.protection.outlook.com [40.107.55.92])
	by mx18-00a35602.pphosted.com (PPS) with ESMTPS id 4j85p60ahx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 29 Nov 2026 15:32:58 +0400 (ZP4)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vScrZvMjIFPIlx8Oi4S/evyJv1eRWSkw5i14WAbslgdZD2Ao4eKZtoCeNPuylFMF4I0XB/w82tK1yRa7WgHj+sb+PyV/sz1SwAOqUwNLoN9+Cs5DdQwPXY/dO5wNcAzSIRA3S+mNaNf8CyquRC1Tb6V9FJxj8m2F1mwJZPZZdsZSV9ktbfBFEMvgOUNqYC3rmIb25kOZfj3yq2KQEBP9qev9/L/5L9prAdRT5wEA5Kmwy62RsTiCsDbRjAE6MP/YAofcGp+y+51c2zQrql/5b0DrrBgkn1ig1834WoL6emUSA1pB5h2CmWf6VR+8MPh8UP5HUM4c8qHnfsXuW7JNmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1cfEUmRF30wUIfWlMAy0c00BXuR0DZVaX3JZECezj7Y=;
 b=wOR2EANLCuXO1i7tfeF6sZRs/If208sftunvioJQM7zvcywIYapCczL9N5xwr7EH3rDowfOJpLMUPUF237DoxF3U0NMxBGDQsDdc2QlQwr6kilF3e7TvJB4cONWRAezd4N2msQQlmnUpjg10fA73eAa173B+DX+ZEvu8dNRtvuY/y/pNppwjUClBY6Fmjsju/UF5au9Z6QmNKKRxdM4lEUgPT+yDfSTcIeoKQogT567YCmxWZteo4DXv2El2HD1V2TrsfRwMfpVI+odlTL4X8Dc75cxO0KTDczwhRrv+rjE/6LwxCGt9LZjhVcSOkCDlYtkeRsS0yj407aOLvfkMRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mbzuai.ac.ae; dmarc=pass action=none header.from=mbzuai.ac.ae;
 dkim=pass header.d=mbzuai.ac.ae; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mbzuai.ac.ae;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=1cfEUmRF30wUIfWlMAy0c00BXuR0DZVaX3JZECezj7Y=;
 b=0yPRfoRRH8Nui2CD2rDM2cLwRBdrRxrZ4uCHvvz+n5oTg2r5RODJ6Q4EYXNsZwdiM7HQtTSwdmBtQgBBkgvk7bpNXwioiNkPXwMWtpKkhdiYb6adJvGyf+9+AS2M9WSfHmT7AWWN7DgGP20gvvxs5lM2dTE6CIwvfxLFiMBxuy0=
Received: from DX3P273MB1075.AREP273.PROD.OUTLOOK.COM (2603:1086:300:3f::7) by
 AU2PPFF9964BBDA.AREP273.PROD.OUTLOOK.COM (2603:1086:208::173) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.12; Sun, 29 Nov 2026 11:32:53 +0000
Received: from DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
 ([fe80::dd9b:1899:a139:711]) by DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
 ([fe80::dd9b:1899:a139:711%5]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 11:32:53 +0000
From: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>
To: Arina Kharlamova <Arina.Kharlamova@mbzuai.ac.ae>
CC: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano
	<daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba
	<lukasz.luba@arm.com>,
        Biju Das <biju.das.jz@bp.renesas.com>,
        Lad Prabhakar
	<prabhakar.mahadev-lad.rj@bp.renesas.com>,
        "linux-pm@vger.kernel.org"
	<linux-pm@vger.kernel.org>
Subject: Re: [PATCH] thermal/drivers/rzg2l: Release the TSU after the thermal
 zone is gone
Thread-Topic: [PATCH] thermal/drivers/rzg2l: Release the TSU after the thermal
 zone is gone
Thread-Index: AQHdf9OppOIPB9gRzEuHLdLZMiC0LbdE6wqA
Date: Sun, 29 Nov 2026 11:32:53 +0000
Message-ID: <653A713E-E429-44FB-970D-1D1F3DE6C358@mbzuai.ac.ae>
References: <20261129-s2p-d98-v1-1-bc490653a604@mbzuai.ac.ae>
In-Reply-To: <20261129-s2p-d98-v1-1-bc490653a604@mbzuai.ac.ae>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mbzuai.ac.ae;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DX3P273MB1075:EE_|AU2PPFF9964BBDA:EE_
x-ms-office365-filtering-correlation-id: 173298cc-f4ca-47c7-c2b7-08df4e0c8205
x-ld-processed: c93272d3-1b07-4b3d-a3b6-19b34a973915,ExtFwd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|786006|366016|23010399003|1800799024|10070799003|376014|38070700021|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261021123027099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006|5023799004|6133799003;
x-microsoft-antispam-message-info:
 r5Lv/cDPiTE7YwNNtclhbcd6DJDx20cWfAnrRMT7Y4ffsxoebUdYFry+aHi+7oNsG1WL6vg696mBa5dum9E2MeqHb3pHpShGRbP9M/OEBhbvneFPsChNQoaP0k+hqIMEQ1brLpl1xCc6Y5fhDLhfyUutK3wOaw7muJCkqrUnWiLBQR5MLNlz5wK7v7rrDLrLxmfSXTa9e/vl2Ip5Co/SLpasXO5dhZIfarhEjnWUSIuqPqRTsTxGtb9lrJxaXBRTka0Apmni7Pm444XLLJGgEZ6cH2eSWMLTZk9OhGf+21BZIkUWx7OLlWcAzcUNFZjNeQUtPeGxdzNNG2k92hI+34Lhwx2TQqSSRJkQf0oKl9Ti3FWCj9bdwVjOH0vmCyPzBXeqI0oGboe+EtF3LyIg65cPc8ikvdp4o2adXosJzVUMBeqzyg4+cKatMCEoLyu1SaQglwpA5YSn5gX+wGTB4lC6jLPYF2XJ25CHv2GfxvQmZQ6lieGDP+jLpEIEJYgF4vVo8Yaa5LN24t0DpdjFZJ8P5Kd/fNqcOBN5nuHwuNusvYW6Fbm04SdK7pvgixDnz4KR+43R/VwKyO8fblOV8WGTeFy5JLDXnTXZVSGcpo/DLHKHXwzR7JwlMYRzlM6WTxXep5SIVnxVWRnYi0srzVK+MlwJL+MHJneAZIEsTzUmn+YU3Q7uqKDArgCOPFbzc+U77jakS1Mxhz0kOUnei7m2bzbhehJP3iGLneXgYpY=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DX3P273MB1075.AREP273.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(786006)(366016)(23010399003)(1800799024)(10070799003)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?6rVvdc42dQqWMWma1lvxFrWclzNzRpFwJ3mM+jlvTj64FGoB20PC+Y1CAapj?=
 =?us-ascii?Q?lxjorxUx+2yBG6RqDddc+g0n5h+MrmUfdZG/oDgFtE0Tp7Gr2Csi+bbL5WJR?=
 =?us-ascii?Q?qcdhi8FmFo/hmmicXcqP+jtMmB30voBA1ZMkg72HVCG1iOebFu5q5Vxer9X+?=
 =?us-ascii?Q?MVsRUnu1X/PDgr+9Y6c5BXdQbL4AzLIU04uU+e8s4GwiRUTCUFdnOi/SOUjA?=
 =?us-ascii?Q?uRp6qdumCM8SHgpQa/6DS7q7ooOKHYVrATq26DZiaQT65KL8imG1XixzNCDb?=
 =?us-ascii?Q?WB9Al1kA3vr/qS4ALRpzpPXxSv7PINAISNBf3/TphGREvxn/84ogCK4eNNqv?=
 =?us-ascii?Q?7fdbbDocSiJdf0Pv5pMDs8jbZUVf5SV0xh5Yj5UAzNawr8xpi3CVVTIFjfOA?=
 =?us-ascii?Q?psThxDfCHTChwKTv1SuBZspzWCCAbAnoBiQPyOwpvTiVULBdJtoNwytb/zGv?=
 =?us-ascii?Q?qMO0RV+7jOfx78SBAsHRwB77jaEve2gtnCmxuwbPpqjVAQkUTihr1I8AHCTJ?=
 =?us-ascii?Q?LKKWov+9piVeEUpR+3C6VgyjjxWhqj/JlPcpqBS3PpY3MxgfJzoUnFxdDDnm?=
 =?us-ascii?Q?czccVkJ1quPg6EdKg7Iv925owV3ZkpRTXfE16eZsRR1u6SRujABZTElUBbCd?=
 =?us-ascii?Q?eKzusFoDnW2Ca4tUViWYw4lKV6r3u+fofjsBWLgowISeH31LfJQiSKX56dAy?=
 =?us-ascii?Q?PAUSTvmV73c6GbtOG+tho8hm38tb+0WFDacvH9Qs4XpUj5cfhxVZ9yJ1EipN?=
 =?us-ascii?Q?uxh2qvpcoT9v6ylq8zJdPZYioRM7/f4Qy+txj/dH60AVWRjBKY1PrHfFqs+s?=
 =?us-ascii?Q?ImVYdGFX5tC59NoJ80On492GoH+HuQFmN2U7Bu8Vr4hZ0USIb5eUmcADxnBg?=
 =?us-ascii?Q?o4oreVHC47auuSt1+mmrE+azoTsKQyd6yWZlOSNOtmayL+h5i03AhwPaEGHk?=
 =?us-ascii?Q?EZfWf2ENT74NobZEmeoIeaMW3oWUazh3qspNRSMavEZ+W7W2yg5pYvGdyWxw?=
 =?us-ascii?Q?XKG8FwI8ZoQdLvIOWGp+DNO6hsZFRwOs8E7mzPsfYJmlvkzQ3o9gY5v1uziW?=
 =?us-ascii?Q?vXgiIl7kAIMDz4iQ19/JuCq1MolOxtXkp+IWArJJkfYaQXW9GucxVECp+HcR?=
 =?us-ascii?Q?GIz4eEg7uKrCAz/O21mx1qYi0PXJZ0C4Vjc4tJXROktMLxDrYx6S5OkEmClU?=
 =?us-ascii?Q?kTty0IBQR592rZnLcgxhmN7VdGi+x9PtIOjwkJPEANg7TIYSdYCdqvdNO+1G?=
 =?us-ascii?Q?/N+vYHHxHp2/Lbub+uvZVSi0Oit4PeDbqXRE/5KWUYtK9ep3qTVtDOTnrJAv?=
 =?us-ascii?Q?mSeZ00+qxMNrSE61zl8CwD5iad0DvZcW/yQmNP/9Qgt55K82XqZ1IlfC7mn5?=
 =?us-ascii?Q?fbNFAbV0V81kHd0w1+Xn12izMHs5hsWRMmZbA+ZJy3dbCddknA9SXLkDWE/r?=
 =?us-ascii?Q?iIqilNoZPFlIU6r7n/YcpCFZLH04TVTEcL4PkZPZxYg67RjHZYuOeJC7+3OG?=
 =?us-ascii?Q?n7GxFN/trmhwOnPigt1/4B2m2hlwq7wm+HZ6ygAPTDgMqTD3n168gyTsRClh?=
 =?us-ascii?Q?qNsUeTNy4ebyCs7aE/uy9X/U4kDnp3shd4HtCfrjfGm3vncLR+mj/Df9Ymyt?=
 =?us-ascii?Q?t7BPmPg6WeirYc0NTLQXbGGGj8K5vKz3wi/JKObbBPkwzoYNAucYUSQdRnHF?=
 =?us-ascii?Q?NAR8AMDXxc0pywDF4f52JZ9AJYM0NjfyHRvPza/G5C5gJycjr0JxV3x3KQD6?=
 =?us-ascii?Q?PEqrSm1rsKPOQqbcgTn7BtwGv4h0QrKt9z+pUAQQylv7mZ0sUvwtB60dGzsG?=
x-ms-exchange-antispam-messagedata-1: wDyDVmKLJmIu+D5LWCYK7SY5/zcxc8Rpgv0=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <B9056B1B4071C940B4BED98BF8498037@AREP273.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-pm@vger.kernel.org
List-Id: <linux-pm.vger.kernel.org>
List-Post: <mailto:linux-pm@vger.kernel.org>
List-Help: <mailto:linux-pm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked:
	AWIGhgnPAe3LVd//v15MabBmf+MLiO1MxrNl3GX2lombMp02UcanRXJgBnwaNSV9GNRBgo5XHn0U2OBwzPITH/jwePgFmREFrluc18TrPiIrTdVGYPjuwUszz+JvEVzaT4w4yFwr0eajthWBxPMQD+xoy2PgTZ1BMNyUUMFsrOU9RjDJPMCDWu4bNJKHEFPsPZDGZEr3mkyxhK1nNqCCYE7s1yNap4Dv2gqSctKT6kSuKXQejIy9wTGrQDtjZBNilltmuqFn07DrQzZN9coORA6iD/RMFb5tm8PC7BffK/VSm27TvLvAuCX+TyHLiXqPMVVLc4tHEgzgYu3O5gvbZw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	uEi8r1nmD5xpzcCZAwYj2COAzA4KYqh2nxuVXtL/yzxqa8tBkSjsXlFaADpL/+6vLJDB0AZpTTCSOajwsv71UmE8jH7h2AX60Kg1SLliiYvpPjS8SKF4WBRxgBKo4jCmSoGgcPgyp8/fAl8Sh+TcD6FIX4MdK0cy+zerG2Cv/3ba+IpbtL5TFLQIxdIU4+1mIz+a/nq0tMf7Vt7hsudrPb27rC3veNgS2PaEwNySL7BIK8PJnui5o38Gr71p14z8A1UinQ7KgRsZXGikY2re79DJ18XJIRak5APWD31ctAcNQTE1JngoCtygWQbrtwyiDXJA0H9+noJTiK3uDxq1DL2/PQDfSema6S3qJeif3nxq83yaJ3Hs8HNt0lYvF0eQcox4kxiJAQnJWNW83NcYUQzrUi2hEhwvXkuK4c6sTcwuGIO/GzFhBqpsMhalvp30MJLxgybP0gb3t9gDBwL5WoTnt+Z0aTNg8dk7DVOvh1tEVBkJh8K82Q/F0YoELUZqGFZHl8w6YbGWuNuf808o7Nb7QqNxYrPQI4BebauTXNVH6+qYXV92k0onYqXCIlFHQdx8i702BslrNcD2FtZ872A+PN3BEf70buXvP0+yKSrF3FkVDX5rNrJ+6VVYh/HK
X-OriginatorOrg: mbzuai.ac.ae
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DX3P273MB1075.AREP273.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-Network-Message-Id: 173298cc-f4ca-47c7-c2b7-08df4e0c8205
X-MS-Exchange-CrossTenant-originalarrivaltime: 29 Nov 2026 11:32:53.7712
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c93272d3-1b07-4b3d-a3b6-19b34a973915
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: DaqIfu9c7NYUws1lMjqtPOAub5wU9Mo8NMfkX2Rq3BeY76s78ho6tBJADfcRNHTAjYCCiEdvPGSEGjBcPJ8tZrcqHbqqGNdwbsKfL/52gnE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AU2PPFF9964BBDA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTI5MDA0NSBTYWx0ZWRfX2Fcdaw041ftf
 NYYnuLE4f6cejf3Z4d1RSPvryASHKr2bl5jdhO5Kx87nsmJJy2rMqlFdfaKNsD0yQ0+LNPn1LD6
 eFN6ClMLWpsHJNXrzafcCmGqrWKwho4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTI5MDA0NSBTYWx0ZWRfXzDM3vemlp/+7
 o0+WDClR31K7kzBG53/iTyixHj09RB+hYimbqB513EmPdYXh/43gW/wqzGHDv0GHyvRQ4nFcWYw
 a57qdDcVvJi6VeqWWHLr3UBkc2tnDsoujXVr2isKOLAuYW7CN4lOqyEkWf9LyAkYYNi88HUjnrJ
 0yzZGkDpFHSPQgthD11yTaI8JP8Z5oZgzb+aJ0PrlblQ9ZNqWDLhc/+AfFSBnSmgqGWfqy6AYW7
 UsEG13CtAOXNxpEWp7SFm8VccDtGmHfzQ91XQU3dN9qroTIRepFdvYArH6HESJOKRA9A5EwXOGk
 xJf8Xoai0wYhwykvYgjr1SX3VhgDyQf9aMMJxAvZqtiYAIlmA5ctgCEMmD+cvlO9Aq60iBv7OHi
 1mNE2IIE5SBdmSHbIVPEHXCmTZxoldBoSCeQFl72R1vd8IYazgLoAzzaPLQOs49Ck1Pk0e0tjBP
 gwbq5LvdkFmYyn7udUA==
X-Proofpoint-ORIG-GUID: ZsQbf0u6gTr3RkxPP2leS0ZWb2MNUrUS
X-Authority-Analysis: v=2.4 cv=c/c+0h9l c=1 sm=1 tr=0 ts=6b0c0d6a cx=c_pps
 a=bIIoOOPgN3bcgIABU7sSxg==:117 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=eQhpb-jf2lorPiKF:21 a=xqWC_Br6kY4A:10
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=x7bEGLp0ZPQA:10 a=aQvQCa7QHqIA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=QdMwLR48cosC4d8wL4pC:22 a=G-a_EjH2cWVWi2pVNK97:22
 a=VwQbUJbxAAAA:8 a=psgm3ngMO9FqbKNDOrAA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: ZsQbf0u6gTr3RkxPP2leS0ZWb2MNUrUS
X-Proofpoint-Virus-Version: vendor=nai engine=6900 definitions=11980
 signatures=596817
X-Proofpoint-Spam-Reason: orgsafe

Hi Biju,

>                       return dev_err_probe(dev, ret, "Failed to start TSU=
\n");
>                       return dev_err_probe(dev, PTR_ERR(zone), "Can't reg=
ister thermal zone\n");

Thank you very much for the review!! I will use dev_err_probe() for both in=
 v2.

Arina

> On 29 Nov 2026, at 11:31, Arina Kharlamova via B4 Relay <devnull+arina.kh=
arlamova.mbzuai.ac.ae@kernel.org> wrote:
>=20
> This Message Is From an Untrusted Sender
> You have not previously corresponded with this sender.
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>=20
> The thermal zone is registered with devm_thermal_of_zone_register(),
> but remove() asserts the TSU reset, drops the runtime PM reference and
> disables runtime PM by hand. devres unregisters the zone only after
> remove() has returned, so in that window the polling work or a sysfs
> read can still call rzg2l_thermal_get_temp() and read TSU_SAD from a
> block held in reset. The probe error path does the same after the zone
> is registered.
>=20
> Register the reset and runtime PM teardown as a devres action right
> after they are set up, so it runs after the zone is unregistered, and
> drop the manual calls from remove() and the error path.
>=20
> Fixes: 673c68bd4839 ("thermal/drivers: Add TSU driver for RZ/G2L")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> ---
> Found by checks derived from the spec2patch kernel API specifications,
> with the help of an AI coding assistant (Claude); I reviewed the
> analysis and the fix.
> ---
> drivers/thermal/renesas/rzg2l_thermal.c | 26 +++++++++++++-------------
> 1 file changed, 13 insertions(+), 13 deletions(-)
>=20
> diff --git a/drivers/thermal/renesas/rzg2l_thermal.c b/drivers/thermal/re=
nesas/rzg2l_thermal.c
> index 90e2ba378a4b..08441ec4b68e 100644
> --- a/drivers/thermal/renesas/rzg2l_thermal.c
> +++ b/drivers/thermal/renesas/rzg2l_thermal.c
> @@ -140,12 +140,12 @@ static int rzg2l_thermal_init(struct rzg2l_thermal_=
priv *priv)
> RZG2L_TSU_SS_TIMEOUT_US);
> }
>=20
> -static void rzg2l_thermal_reset_assert_pm_disable_put(struct platform_de=
vice *pdev)
> +static void rzg2l_thermal_reset_assert_pm_disable_put(void *data)
> {
> - struct rzg2l_thermal_priv *priv =3D dev_get_drvdata(&pdev->dev);
> + struct rzg2l_thermal_priv *priv =3D data;
>=20
> - pm_runtime_put(&pdev->dev);
> - pm_runtime_disable(&pdev->dev);
> + pm_runtime_put(priv->dev);
> + pm_runtime_disable(priv->dev);
> reset_control_assert(priv->rstc);
> }
>=20
> @@ -154,7 +154,6 @@ static void rzg2l_thermal_remove(struct platform_devi=
ce *pdev)
> struct rzg2l_thermal_priv *priv =3D dev_get_drvdata(&pdev->dev);
>=20
> thermal_remove_hwmon_sysfs(priv->zone);
> - rzg2l_thermal_reset_assert_pm_disable_put(pdev);
> }
>=20
> static int rzg2l_thermal_probe(struct platform_device *pdev)
> @@ -185,6 +184,12 @@ static int rzg2l_thermal_probe(struct platform_devic=
e *pdev)
> pm_runtime_enable(dev);
> pm_runtime_get_sync(dev);
>=20
> + ret =3D devm_add_action_or_reset(dev,
> + rzg2l_thermal_reset_assert_pm_disable_put,
> + priv);
> + if (ret)
> + return ret;
> +
> priv->calib0 =3D rzg2l_thermal_read(priv, OTPTSUTRIM_REG(0));
> if (priv->calib0 & OTPTSUTRIM_EN_MASK)
> priv->calib0 &=3D OTPTSUTRIM_MASK;
> @@ -201,30 +206,25 @@ static int rzg2l_thermal_probe(struct platform_devi=
ce *pdev)
> ret =3D rzg2l_thermal_init(priv);
> if (ret) {
> dev_err(dev, "Failed to start TSU");
> - goto err;
> + return ret;
> }
>=20
> zone =3D devm_thermal_of_zone_register(dev, 0, priv,
> &rzg2l_tz_of_ops);
> if (IS_ERR(zone)) {
> dev_err(dev, "Can't register thermal zone");
> - ret =3D PTR_ERR(zone);
> - goto err;
> + return PTR_ERR(zone);
> }
>=20
> priv->zone =3D zone;
> ret =3D thermal_add_hwmon_sysfs(priv->zone);
> if (ret)
> - goto err;
> + return ret;
>=20
> dev_dbg(dev, "TSU probed with %s calibration values",
> rzg2l_thermal_read(priv, OTPTSUTRIM_REG(0)) ? "hw" : "sw");
>=20
> return 0;
> -
> -err:
> - rzg2l_thermal_reset_assert_pm_disable_put(pdev);
> - return ret;
> }
>=20
> static const struct of_device_id rzg2l_thermal_dt_ids[] =3D {
>=20
> ---
> base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
> change-id: 20261129-s2p-d98-1edd13b559fc
>=20
> Best regards,
> --=20
> Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
>=20
>=20
>=20
>=20

