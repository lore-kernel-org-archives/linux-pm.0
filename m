Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.15
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797600705;
	b=zGUEEZEwXi7duIEKAumoGxq5Pu25HMraxWie8UUIrBd8vjuoEQtUpBLRdictrMfDGNG/
	 X4L8r60u9/e2401zYKCOhqPk1uKQ4tJL6cHiAYP/pKmKux2RXvdpmNA9RDXvE2uz6eBnw
	 afOHythzbb5LPFy2YeGU7HY0IPaeh2nOy9lxp9v3e4LTrvVLP40Jm6cymeUEbC40/Esyh
	 WQFrNreOsrSDwBfmiQ/jXz+w1Um3Jcww2pDuQlM47W/NRUj59xNvl3u8gEsU9giZ6+ATb
	 8kbpn8opw+j5uRCKzj6bzVo0sGnQ3vTphm8cKVPUNuvW0XLsvjx5xAZr7QGdZAaC+SA==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600705;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:
	 DKIM-Signature:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:Accept-Language:Content-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-mailer:
	 Authentication-Results-Original:x-ms-traffictypediagnostic:
	 client-request-id:request-id:X-MS-Office365-Filtering-Correlation-Id:
	 x-checkrecipientrouted:nodisclaimer:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam-Untrusted:
	 X-Microsoft-Antispam-Message-Info-Original:
	 X-Forefront-Antispam-Report-Untrusted:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:
	 X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-EOPAttributedMessage:
	 X-MS-Exchange-Transport-CrossTenantHeadersStripped:
	 X-MS-PublicTrafficType:X-MS-Office365-Filtering-Correlation-Id-Prvs:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=62ZRxlxYX1FfpQ38jtKbRWiCbf2lkV0Qw0pvMP/gDJQ=;
	b=NwoiwdifpBMKYlxHo28f3fwYYJwIXAX/Te62TtjFfQoOaer+bNGXDFD658U2IW0YjTsO
	 +HpgkYyERSvxAtZJ/tZLa0aVXII4No3fZ8R4ticaiYB8qU4QLKdZhmpwOnzJtgh1lgn64
	 LXNlGX01DLAyfjOdGw6w0Af3V3HXL2WOEVxGNfApL+donBVV4cxD6o3Q2CpeLomVpGKKq
	 9jc+pMVbGxZzPedFSWcpCwe/RBRGJOszNVIwFiF1qjd0iYrJ9xVTZ25NWNKEIB+S7Ze8A
	 Ri9lxcGKCQg1r15i/wx/mfu65ef5eF8pngN1vk0CBQzf8lkG5VOwIUP9//zqMLQ45LA==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=dzbP7iF9;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=dzbP7iF9;
	arc=pass header.oldest-pass=2 smtp.remote-ip=52.101.65.15
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011015.outbound.protection.outlook.com [52.101.65.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A69F606A32D;
	Fri, 18 Dec 2026 13:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A69F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=dzbP7iF9;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=selector1 header.b=dzbP7iF9
ARC-Seal: i=2; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=pass;
 b=DDqvQZUomBnGVJ4t0JvJ1jQMGK16TRW5Sar7tmDxxcygM9Za3dCschUJosuskfYhPSZveZNjVX4ZeUm3vk+aG62rC2GiQVBCp6rxeWh9r/u7cJJKPpTH+KVesd4v68hXSyYPteRSVMlkEudCYXjwKnh2GhhcpuM6VOCEpUhewgL0ACV/hAVIa63L46I36kRVr+0qfdpc/Etd6usShIy8DGWlJuK4o+rp2q0t9scNvZ8MXtvGe5UG7MHGsaC/2PKeY59ySNJG7Wgog0qQ1WVh3nN729akSJoFxakKyyJbLfqyzeQitgxEbtrFTovORiT538XnyxNLmhA8LBROjnvU+g==
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=62ZRxlxYX1FfpQ38jtKbRWiCbf2lkV0Qw0pvMP/gDJQ=;
 b=SMmIyrKIyZ57vuJUG1sWeN3pfqkIyRwZHH+rb4F+2HTwjp8FcuLGGlN78/IhJi0/afjl5RMYvFfQl6dl4mq57yVod3SFYn8jLutrPXtyAHk1P9KIVt5EdPVh80y2lZjknxbCvj85GZzop7IqcZ1KM5wF/Xo81FBAW2iPxGvRLFguaUfF/s+QOSL7qH81kA1ik4E/458Q6LtxmobkPotf1A/OF165+7WnvRGUrFh/GjW5diLQqrjUg1+LkmJGUJKuMoLhc6gZBSIC7CKWWBD+0uoRNVooXFiteyDVzZ2TnnH1b0TNXNUWg2ErkLq+aehyI+nIDMIOJUJHprJVeprVkA==
ARC-Authentication-Results: i=2; mx.microsoft.com 1; spf=pass (sender ip is
 4.158.2.129) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=arm.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=arm.com;
 dkim=pass (signature was verified) header.d=arm.com; arc=pass (0 oda=1 ltdi=1
 spf=[1,1,smtp.mailfrom=arm.com] dkim=[1,1,header.d=arm.com]
 dmarc=[1,1,header.from=arm.com])
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=62ZRxlxYX1FfpQ38jtKbRWiCbf2lkV0Qw0pvMP/gDJQ=;
 b=dzbP7iF9SLZj10iOeVZ8uBQfuJhcHHoGTTDGFHJqEIvBjJrKYPLcvA4DVXS8gxQ5pEH0t4I626ykFqOBr3+Mh1rRIp9iRD2JCvcPqIvjlPxutwYTEwmKYq3FCaxjsgCFFFGIS7yOXml0u29rOz9Ufwemms7lEv5FPMbLqY81szU=
Received: from FR4P281CA0223.DEUP281.PROD.OUTLOOK.COM (2603:10a6:d10:e4::6) by
 VI0PR08MB11597.eurprd08.prod.outlook.com (2603:10a6:800:2e7::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 13:31:38 +0000
Received: from MI3PEPF0000848F.eurprd03.prod.outlook.com
 (2603:10a6:d10:e4:cafe::4b) by FR4P281CA0223.outlook.office365.com
 (2603:10a6:d10:e4::6) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.8 via Frontend Transport; Fri, 18
 Dec 2026 13:31:38 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 4.158.2.129) smtp.mailfrom=arm.com; dkim=pass (signature was verified)
 header.d=arm.com;dmarc=pass action=none header.from=arm.com;
Received-SPF: Pass (protection.outlook.com: domain of arm.com designates
 4.158.2.129 as permitted sender) receiver=protection.outlook.com;
 client-ip=4.158.2.129; helo=outbound-uk1.az.dlp.m.darktrace.com; pr=C
Received: from outbound-uk1.az.dlp.m.darktrace.com (4.158.2.129) by
 MI3PEPF0000848F.mail.protection.outlook.com (10.167.240.150) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.731.6
 via Frontend Transport; Fri, 18 Dec 2026 13:31:37 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OT5Dj1hNHlbp1vxPi5mIV70BSU2bnuPGN7o3N3Sde7x439vxdCPCkYOrJwLmJPkanBAXxsMGY1QASXRPjd+V//hwTp1aJ7lYKLtGetdzsCwUQL66XCAXy2hwriQSIktGXDo6i5LkfR8ovDSxo2ZGHdxgIgw70eaCmhEjaqIUqn+Xoxfa8YOFJvQitUvDWsBYjm1DmlpAuZ8Z6qHVsFIPiw0WsgbGzNZlSk35u74RE7uPepxjF/TNcNJWbTv9626ooKCXW+AS3JVSm1vFi+UPedz9b1IOj1SPoVT8Gw+Y57+Q7B5jA69maPp49OEZ+aBb3k37hy7nsBh5KjXT1TabQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=62ZRxlxYX1FfpQ38jtKbRWiCbf2lkV0Qw0pvMP/gDJQ=;
 b=vwuzBFuiDbbAAALUwIpL6nmBI5zZpcWRMBsV3SMw9EMHqiDG51Fqso34DcXwKhspZBa9c5xb+Ahp1luNUBOjvhoRI4IVq4q9v0UOvMyXLptfgZIaJq560Z2l7sPV8dvlyiydBED6o2AuMN+4zhN+fZjm5XC8mL9X2M+7ncliW46jP6Ic+UtmPE/UlxB/D/TEZTom/5BS2Ykxp+mCXTKL6rasUkpEehAAVUqTjg0u24nklBOBcROoHh9mXhfwFz7ta6mEs8UwhT0LKskPgK1FHn4ol3hIPJyBenhEo7vauX1zlOtqwWSC8S94XHmA6Gsg/3149fplf6uDZS6IE08W5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=arm.com; dmarc=pass action=none header.from=arm.com; dkim=pass
 header.d=arm.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arm.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=62ZRxlxYX1FfpQ38jtKbRWiCbf2lkV0Qw0pvMP/gDJQ=;
 b=dzbP7iF9SLZj10iOeVZ8uBQfuJhcHHoGTTDGFHJqEIvBjJrKYPLcvA4DVXS8gxQ5pEH0t4I626ykFqOBr3+Mh1rRIp9iRD2JCvcPqIvjlPxutwYTEwmKYq3FCaxjsgCFFFGIS7yOXml0u29rOz9Ufwemms7lEv5FPMbLqY81szU=
Received: from DB9PR08MB11530.eurprd08.prod.outlook.com (2603:10a6:10:60c::19)
 by PA4PR08MB6191.eurprd08.prod.outlook.com with HTTP via P2P; Fri, 18 Dec
 2026 13:31:05 +0000
Received: from DB9PR08MB11530.eurprd08.prod.outlook.com
 ([fe80::7ec4:78b7:7460:ced3]) by DB9PR08MB11530.eurprd08.prod.outlook.com
 ([fe80::7ec4:78b7:7460:ced3%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 13:31:05 +0000
From: Pranav Madhu <Pranav.Madhu@arm.com>
To: Philip Radford <Philip.Radford@arm.com>
CC: "arm-scmi@vger.kernel.org" <arm-scmi@vger.kernel.org>, "d-gole@ti.com"
	<d-gole@ti.com>, "dan.carpenter@linaro.org" <dan.carpenter@linaro.org>,
	"etienne.carriere@st.com" <etienne.carriere@st.com>, "f.fainelli@gmail.com"
	<f.fainelli@gmail.com>, "james.quinlan@broadcom.com"
	<james.quinlan@broadcom.com>, "linux-arm-kernel@lists.infradead.org"
	<linux-arm-kernel@lists.infradead.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "linux-pm@vger.kernel.org"
	<linux-pm@vger.kernel.org>, "michal.simek@amd.com" <michal.simek@amd.com>,
	"peng.fan@oss.nxp.com" <peng.fan@oss.nxp.com>, "quic_sibis@quicinc.com"
	<quic_sibis@quicinc.com>, Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
	Sudeep Holla <Sudeep.Holla@arm.com>, "vincent.guittot@linaro.org"
	<vincent.guittot@linaro.org>
Subject: Re: [PATCH v11 00/14] Add support for SCMIv4.0 Powercap Extensions
Thread-Topic: [PATCH v11 00/14] Add support for SCMIv4.0 Powercap Extensions
Thread-Index: AQHdjvQIQfQP5z281EKmdfm3tZEsQg==
Date: Fri, 18 Dec 2026 13:31:05 +0000
Message-ID: <0275B748-E8F7-4D66-A9C2-A17426D591EF@arm.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-mailer: Apple Mail (2.3864.700.51.1.4)
Authentication-Results-Original: mx.microsoft.com 1; dkim=none (message not
 signed) header.d=none;dmarc=none action=none header.from=arm.com;
x-ms-traffictypediagnostic:
	DB9PR08MB11530:EE_|PA4PR08MB6191:EE_|MI3PEPF0000848F:EE_|VI0PR08MB11597:EE_
client-request-id: fa400d8d-f2b8-4c73-8893-d07d151a84d5
request-id: 56d4ae82-b33a-4b8b-f020-08df5d0b2acc
X-MS-Office365-Filtering-Correlation-Id: 59901e8e-1b81-4dd0-f30c-08df5d0b3e54
x-checkrecipientrouted: true
nodisclaimer: true
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam-Untrusted:
 BCL:0;ARA:13230040|23010399003|366016|1800799024|7416014|376014|56012099006|11063799006|38070700021|18002099003|10067099003;
X-Microsoft-Antispam-Message-Info-Original:
 g2rcUIsXkWqTlcY/HKkgGl8AbbwRsghpht7g0X1DZtzEM3OOF+s7tfm/yNyCDk459hzZ8krFEtHz44G7nki2RPtizNjfmwtT3h4h5G5vnfK8R0I32C8jGQxM6WwOiYnJbADTpm5dSrBAFz1Ly89oqLq8xkR1DRCG6bpCPuZuPH6M0rKoewVX0y7nd7KVRIpk/P+O4D4i8HE/HgKgGKMGKZVfFYh+W+h0I3Kggp4lxJs6r61bGAcpAHbX8n1W6+fCsYy9YVSquExpcoHDVtfPHTvjWIYGaCVFOrbhvYaB+7liCBjwDaAX7XppGGKp++vufKCZ4dNpYQ4LvXy+4Tnx0mTKmE6I9OAumUzKX8b9C2Eln/N5f9o2KO18eqzlA1Xki8eE+lMPFbHa65rtg9wYlalo9O7gF33bEy+1UnhkW50tjczF8RHFTV1WkwjWwOzsdtv5PvscHcAHw+0M7eVhkexVUWDIj1RSM8wTa/4tG8P7HXmLicOn/9GHYFVRlsjv2cWzAZnbAh7Qx5nYxHBhkRax0W8FoA2QsfSJsqxiSfjwqEyWxjBoFWL5SGU3nP1MhG33Y1uP8UDGmeNAkBS2opjjKIQsRkVE/OMSpGssFB5ig04h0WyR9rxGqHZJFhzupTB9WltIjQOthz68VnQNajGv7zIksi343qMsBEze+JAebm6OOtSgy2pOt2Voyl+YH+FljX1RnJcLu8/TfI272ANUrQjoO3AFPduHsKVbzIw=
X-Forefront-Antispam-Report-Untrusted:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(7416014)(376014)(56012099006)(11063799006)(38070700021)(18002099003)(10067099003);DIR:OUT;SFP:1101;
Content-Type: text/plain; charset="us-ascii"
Content-ID: <8737F1FAC9994A4295DCCB025999137F@eurprd08.prod.outlook.com>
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
 Kbsr+h2BenNkpSzpxYW9u2ux5J6Hw9cxMl0zeBVXj/G13DkvyegERfmJcCGZYPuuzhLeAf2jCSUpOy6uqvuyqQWYBaVzfjYyGPcE77hSDJYizlnU0la7F0ftqV9KUFJtZwStjdcMKzSKbEW33erzOcpei0duhyvD4n1J7sID8LQiJxmRZfzkp7SrVKKrfveYDhARn12/PZEUwXwCRv31xNH4/59kUG0UQMJiLCP3GgiUNTVtaK7U8X056a5LqFt/HGDRcnOkorNSpv+ELTxUm6XR7CO8gSxCLB46eZkMjPF7I+Vz8MkpQTQz37tTWf1Ea+CbnnCeBw/wS+CNdh3ERA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PA4PR08MB6191
X-EOPAttributedMessage: 0
X-MS-Exchange-Transport-CrossTenantHeadersStripped:
 MI3PEPF0000848F.eurprd03.prod.outlook.com
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id-Prvs:
	56d4ae82-b33a-4b8b-f020-08df5d0b2acc
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|35042699022|14060799003|1800799024|36860700016|23010399003|82310400026|376014|7416014|18002099003|10067099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	t/f4VdZk6IuOHwEyPwR7AjtwOeh52nUcKhdl/dB+Ro8QqiUFSc43N/p6N9tlgZlkRYntOr+Efkffy8CeEWzw3FTuo7dxsZrU8O5GGIjPb74IinBXXiiuV/69Ps2h3/lb0iAgQwayAjnQJau6+MlAw/Om/ithyCDMtOkRz2IRu5B+suU2bFR9uLKGy1VzkO871Pdf9GUglUksF45WUAgewFiV1KApf8NWNluCshiZdvLXSYiFVUq4nART8BEV+vXUkC0o8nyBKspyeby2NAvadGhq2BWW9QZGTBapHO2jkIyjvIzr844DzIpSKnxE5k3YBQZlMDGL3UWLXwq8ng7IcxYWWGH6w2zUdPm+8aW6xuimgNYTOsG9Ih529d2TLkYmqf4mc8UyxPMIp1+NsX+QF/PeVGG5QScV1XFc8AC3JT0MndRYiR/m/y4BHI7+iLVWprxl01zchY5YEFhZNVZ1DzSgD7UBItV8aDVZLGprYqkl5gZn9puNVXWpa3BZHrNxbky4tOkO3ISaFCkmlyZAH6499OEQneAnDXkePax+XT6O34s4wWYzrroJUznqTZ/6FyHQO3yOVnCAQfsIHpH52SvPf1wbokDo1GBGgKIjAAe5cXXJXbsWfzFYwZsfVLn0OujE24otYu7bJXs7yOTVBZ5d1mkL7gGvuwqR4R6thphXhGdvxa66Lfx+lVLwWWpkwI6YUltSLoXXQtn2EL7OCA==
X-Forefront-Antispam-Report:
	CIP:4.158.2.129;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:outbound-uk1.az.dlp.m.darktrace.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(35042699022)(14060799003)(1800799024)(36860700016)(23010399003)(82310400026)(376014)(7416014)(18002099003)(10067099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	q9/e6muQtxfeXCcc3bFidaI4ZEur+v1l58jGXbP4NuHG+oRsAdfwVpp+4y6HMxmROgDWcwXXao+H4yyE9c5yATlpY9KnJY+AUGZWmtW9CsI3KAp/nMhCbs0+yaKsYZfwGjzwusFb2adKmqD+Gze08Rls+IZUeOuN1ps2vapKRHa8Zk9TuObGBJnG7bxJHh1N59aB8GHtZgFZpFbLu3Mv5dO5NOs/mYPPpmGfvby5SKjB2G1e8KBeHmzt4HjPgYimc6jJY+OVWL78C4o4nfs0xyDL/Oi0gh8gIHIWEWFH+LkYDTwdNUM5CpKA4qOcz6e75EPLxktDRi5LcsGGJB2DkPOsZJxikxTMCzU0nvkMUTnPyKZshfkkvYcFSJ+Xmq7fq6rdubyb+foIQBRPbsoIiwmHJgteh7quiHbIbaTKamYdo6JtYc28aaCpSPJFnrQz
X-OriginatorOrg: arm.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:31:37.9942
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 59901e8e-1b81-4dd0-f30c-08df5d0b3e54
X-MS-Exchange-CrossTenant-Id: f34e5979-57d9-4aaa-ad4d-b122a662184d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=f34e5979-57d9-4aaa-ad4d-b122a662184d;Ip=[4.158.2.129];Helo=[outbound-uk1.az.dlp.m.darktrace.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MI3PEPF0000848F.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR08MB11597


For the series,=20
Tested-by: Pranav Madhu <pranav.madhu@arm.com>
