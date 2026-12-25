/* Changed by BestRP, last on 2026-12-25; GPL-3.0, like the original. Original: https://github.com/Qbox-project/qbx_idcard/tree/d7594012d398bad6b0726e59cf45ea67fda3f67c - what was changed: README.md of this folder. */
// config.js
const config = {
    idCardSettings: {
        closeKey: 'Backspace',
        autoClose: {
            status: false, // or true
            time: 3000
        }
    },
    licenses: {
        'id_card': {
            header: 'Identity',
            background: '#ebf7fd',            
            backgroundImage: '',
            prop: 'prop_franklin_dl'
        },
        'driver_license': {
            header: 'Driver License',
            background: '#febbbb',
            backgroundImage: '',
            prop: 'prop_franklin_dl',
        },
        'weaponlicense': {
            header: 'Weapon License',
            background: '#c7ffe5',
            backgroundImage: '',
            prop: 'prop_franklin_dl',
        },
        'lawyerpass': {
            header: 'Lawyer Pass',
            background: '#f9c491',
            backgroundImage: '',
            prop: 'prop_cs_r_business_card'
        }
    }
};

export default config;
